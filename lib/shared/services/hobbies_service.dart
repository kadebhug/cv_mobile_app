import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../models/resume_models.dart';
import '../../core/database/database.dart' as db;
import 'resume_dao.dart';

class HobbiesService {
  final db.ResumeDatabase _database;
  late final ResumeService _resumeService;

  HobbiesService(this._database) {
    _resumeService = ResumeService(_database);
  }

  // Get hobbies stream for a resume
  Stream<List<Hobby>> getHobbiesStream(String resumeId) {
    return _resumeService.hobbiesDao.getHobbiesByResumeId(resumeId).map(
      (dataList) => dataList.map((item) => Hobby(
        id: item.id,
        resumeId: item.resumeId,
        name: item.name,
        description: item.description,
        category: item.category,
        orderIndex: item.orderIndex,
      )).toList(),
    ).handleError((error) {
      print('HobbiesService: Error in hobbies stream: $error');
      return <Hobby>[];
    });
  }

  // Save hobby (create or update)
  Future<void> saveHobby(Hobby hobby) async {
    try {
      if (hobby.id.isEmpty) {
        // Create new hobby
        await _resumeService.hobbiesDao.createHobby(
          db.HobbiesCompanion.insert(
            id: const Uuid().v4(),
            resumeId: hobby.resumeId,
            name: hobby.name,
            description: hobby.description,
            category: hobby.category,
            orderIndex: hobby.orderIndex,
          ),
        );
      } else {
        // Update existing hobby
        await _resumeService.hobbiesDao.updateHobby(
          db.HobbiesCompanion(
            id: Value(hobby.id),
            resumeId: Value(hobby.resumeId),
            name: Value(hobby.name),
            description: Value(hobby.description),
            category: Value(hobby.category),
            orderIndex: Value(hobby.orderIndex),
        ),
        );
      }
    } catch (e) {
      print('HobbiesService: Error saving hobby: $e');
      rethrow;
    }
  }

  // Delete hobby
  Future<void> deleteHobby(String hobbyId) async {
    try {
      await _resumeService.hobbiesDao.deleteHobby(hobbyId);
    } catch (e) {
      print('HobbiesService: Error deleting hobby: $e');
      rethrow;
    }
  }

  // Reorder hobbies
  Future<void> reorderHobbies(List<String> hobbyIds) async {
    try {
      await _resumeService.hobbiesDao.reorderHobbies(hobbyIds);
    } catch (e) {
      print('HobbiesService: Error reordering hobbies: $e');
      rethrow;
    }
  }

  // Get hobby categories
  static const List<String> hobbyCategories = [
    'Sports & Fitness',
    'Arts & Creative',
    'Technology',
    'Travel & Adventure',
    'Reading & Learning',
    'Music & Entertainment',
    'Cooking & Food',
    'Gaming',
    'Photography',
    'Volunteering',
    'Collecting',
    'Other',
  ];

  // Get hobby suggestions by category
  static const Map<String, List<String>> hobbySuggestions = {
    'Sports & Fitness': [
      'Running', 'Cycling', 'Swimming', 'Gym Workouts', 'Yoga', 'Pilates',
      'Basketball', 'Soccer', 'Tennis', 'Golf', 'Rock Climbing', 'Hiking',
      'Martial Arts', 'Dancing', 'CrossFit', 'Weightlifting',
    ],
    'Arts & Creative': [
      'Painting', 'Drawing', 'Sculpting', 'Photography', 'Digital Art',
      'Crafts', 'Knitting', 'Sewing', 'Pottery', 'Calligraphy',
      'Creative Writing', 'Poetry', 'DIY Projects', 'Woodworking',
    ],
    'Technology': [
      'Programming', 'Web Development', 'Mobile App Development',
      '3D Printing', 'Arduino Projects', 'Raspberry Pi', 'AI/ML',
      'Cybersecurity', 'Blockchain', 'Game Development', 'Data Science',
    ],
    'Travel & Adventure': [
      'Backpacking', 'Road Trips', 'International Travel', 'Camping',
      'Mountain Climbing', 'Scuba Diving', 'Skydiving', 'Sailing',
      'Cultural Exploration', 'Historical Sites', 'Nature Photography',
    ],
    'Reading & Learning': [
      'Fiction', 'Non-fiction', 'Science Fiction', 'Biographies',
      'History', 'Philosophy', 'Science', 'Language Learning',
      'Online Courses', 'Podcasts', 'Documentaries', 'Research',
    ],
    'Music & Entertainment': [
      'Playing Guitar', 'Piano', 'Singing', 'DJing', 'Music Production',
      'Concerts', 'Theater', 'Movies', 'TV Shows', 'Board Games',
      'Video Games', 'Comedy', 'Magic', 'Juggling',
    ],
    'Cooking & Food': [
      'Baking', 'Cooking', 'Wine Tasting', 'Beer Brewing', 'Food Photography',
      'Recipe Development', 'Restaurant Reviews', 'Food Blogging',
      'International Cuisine', 'Fermentation', 'Gardening',
    ],
    'Gaming': [
      'Video Games', 'Board Games', 'Card Games', 'Puzzle Solving',
      'Escape Rooms', 'Role-playing Games', 'Strategy Games',
      'Esports', 'Game Development', 'Gaming Content Creation',
    ],
    'Photography': [
      'Landscape Photography', 'Portrait Photography', 'Street Photography',
      'Wildlife Photography', 'Macro Photography', 'Astrophotography',
      'Photo Editing', 'Videography', 'Drone Photography',
    ],
    'Volunteering': [
      'Community Service', 'Animal Welfare', 'Environmental Conservation',
      'Education', 'Healthcare', 'Food Banks', 'Homeless Shelters',
      'Disaster Relief', 'Mentoring', 'Fundraising',
    ],
    'Collecting': [
      'Stamps', 'Coins', 'Vinyl Records', 'Comic Books', 'Action Figures',
      'Trading Cards', 'Antiques', 'Art', 'Books', 'Watches',
      'Wine', 'Hot Wheels', 'LEGO Sets',
    ],
    'Other': [
      'Meditation', 'Astrology', 'Tarot Reading', 'Genealogy',
      'Bird Watching', 'Fishing', 'Hunting', 'Model Building',
      'Amateur Radio', 'Ham Radio', 'Beekeeping', 'Aquaponics',
    ],
  };
} 