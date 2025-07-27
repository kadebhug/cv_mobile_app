import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../core/database/database.dart' as db;
import '../models/resume_models.dart';
import 'resume_dao.dart';

class SkillsService {
  final ResumeService _resumeService;
  final Uuid _uuid = const Uuid();

  SkillsService(db.ResumeDatabase database) 
      : _resumeService = ResumeService(database);

  // Get all skills for a resume
  Stream<List<Skill>> getSkillsStream(String resumeId) {
    print('SkillsService: Getting skills stream for resume: $resumeId');
    try {
      return _resumeService.skillsDao.getSkillsByResumeId(resumeId)
          .map((dbSkills) {
            print('SkillsService: Database returned ${dbSkills.length} skills');
            for (final dbSkill in dbSkills) {
              print('SkillsService: DB Skill - ID: ${dbSkill.id}, Name: ${dbSkill.name}, Category: ${dbSkill.category}, ResumeId: ${dbSkill.resumeId}');
            }
            final skills = dbSkills.map((dbSkill) => Skill(
              id: dbSkill.id,
              resumeId: dbSkill.resumeId,
              name: dbSkill.name,
              category: dbSkill.category,
              proficiencyLevel: dbSkill.proficiencyLevel,
              orderIndex: dbSkill.orderIndex,
            )).toList();
            print('SkillsService: Mapped to ${skills.length} skills');
            for (final skill in skills) {
              print('SkillsService: Model Skill - ID: ${skill.id}, Name: ${skill.name}, Category: ${skill.category}, ResumeId: ${skill.resumeId}');
            }
            return skills;
          }).handleError((error) {
            print('SkillsService: Error in skills stream: $error');
            return <Skill>[];
          });
    } catch (e) {
      print('SkillsService: Error creating skills stream: $e');
      return Stream.value(<Skill>[]);
    }
  }

  // Get skills by category
  Stream<List<Skill>> getSkillsByCategoryStream(String resumeId, String category) {
    return _resumeService.skillsDao.getSkillsByCategory(resumeId, category)
        .map((dbSkills) => dbSkills.map((dbSkill) => Skill(
          id: dbSkill.id,
          resumeId: dbSkill.resumeId,
          name: dbSkill.name,
          category: dbSkill.category,
          proficiencyLevel: dbSkill.proficiencyLevel,
          orderIndex: dbSkill.orderIndex,
        )).toList());
  }

  // Save a single skill
  Future<void> saveSkill(Skill skill) async {
    try {
      print('SkillsService: Saving skill - ${skill.name} for resume ${skill.resumeId}');
      
      // Validate skill data
      if (skill.name.isEmpty || skill.category.isEmpty || skill.resumeId.isEmpty) {
        throw Exception('Invalid skill data: name, category, and resumeId are required');
      }
      
      if (skill.id.isEmpty) {
        // Create new skill
        final skillId = _uuid.v4();
        print('SkillsService: Creating new skill with ID: $skillId');
        
        await _resumeService.skillsDao.createSkill(
          db.SkillsCompanion.insert(
            id: skillId,
            resumeId: skill.resumeId,
            name: skill.name,
            category: skill.category,
            proficiencyLevel: Value(skill.proficiencyLevel),
            orderIndex: skill.orderIndex,
          ),
        );
        print('SkillsService: Successfully created skill');
      } else {
        // Update existing skill
        print('SkillsService: Updating existing skill with ID: ${skill.id}');
        
        await _resumeService.skillsDao.updateSkill(
          db.SkillsCompanion(
            id: Value(skill.id),
            resumeId: Value(skill.resumeId),
            name: Value(skill.name),
            category: Value(skill.category),
            proficiencyLevel: Value(skill.proficiencyLevel),
            orderIndex: Value(skill.orderIndex),
          ),
        );
        print('SkillsService: Successfully updated skill');
      }
    } catch (e) {
      print('SkillsService: Error saving skill: $e');
      rethrow;
    }
  }

  // Save multiple skills (for bulk operations)
  Future<void> saveSkills(List<Skill> skills) async {
    for (final skill in skills) {
      await saveSkill(skill);
    }
  }

  // Delete a skill
  Future<void> deleteSkill(String skillId) async {
    await _resumeService.skillsDao.deleteSkill(skillId);
  }

  // Delete all skills for a resume
  Future<void> deleteAllSkillsForResume(String resumeId) async {
    final skills = await getSkillsStream(resumeId).first;
    for (final skill in skills) {
      await deleteSkill(skill.id);
    }
  }

  // Reorder skills
  Future<void> reorderSkills(List<String> skillIds) async {
    await _resumeService.skillsDao.reorderSkills(skillIds);
  }

  // Get skill categories for a resume
  Future<List<String>> getSkillCategories(String resumeId) async {
    return await _resumeService.skillsDao.getSkillCategories(resumeId);
  }

  // Replace all skills for a resume (useful for bulk updates)
  Future<void> replaceSkills(String resumeId, List<Skill> newSkills) async {
    await _resumeService.database.transaction(() async {
      // Delete existing skills
      await deleteAllSkillsForResume(resumeId);
      
      // Add new skills with proper order indices
      for (int i = 0; i < newSkills.length; i++) {
        final skill = newSkills[i].copyWith(
          id: '', // Will be generated
          resumeId: resumeId,
          orderIndex: i,
        );
        await saveSkill(skill);
      }
    });
  }
} 