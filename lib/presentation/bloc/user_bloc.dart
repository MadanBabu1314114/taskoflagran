import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskoflagran/presentation/bloc/user_event.dart';
import 'package:taskoflagran/presentation/bloc/user_state.dart';
import '../../data/models/user_model.dart';
 
class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(UserInitial()) {
    on<LoadUsers>(_onLoadUsers);
    on<EditUser>(_onEditUser);
  }

  List<UserModel> _userList = [];

  void _onLoadUsers(LoadUsers event, Emitter<UserState> emit) {
    final jsonData = [
       {
        "id": 1,
        "name": "John Doe",
        "email": "john.doe@example.com",
        "phone": "+1-202-555-0110",
        "city": "New York",
      },
      {
        "id": 2,
        "name": "Jane Smith",
        "email": "jane.smith@example.com",
        "phone": "+1-202-555-0111",
        "city": "Los Angeles",
      },
      {
        "id": 3,
        "name": "Robert Johnson",
        "email": "robert.johnson@example.com",
        "phone": "+1-202-555-0112",
        "city": "Chicago",
      },
      {
        "id": 4,
        "name": "Emily Davis",
        "email": "emily.davis@example.com",
        "phone": "+1-202-555-0113",
        "city": "Houston",
      },
      {
        "id": 5,
        "name": "Michael Brown",
        "email": "michael.brown@example.com",
        "phone": "+1-202-555-0114",
        "city": "Phoenix",
      },
      {
        "id": 6,
        "name": "Linda Wilson",
        "email": "linda.wilson@example.com",
        "phone": "+1-202-555-0115",
        "city": "Philadelphia",
      },
      {
        "id": 7,
        "name": "David Miller",
        "email": "david.miller@example.com",
        "phone": "+1-202-555-0116",
        "city": "San Antonio",
      },
      {
        "id": 8,
        "name": "Sarah Moore",
        "email": "sarah.moore@example.com",
        "phone": "+1-202-555-0117",
        "city": "San Diego",
      },
      {
        "id": 9,
        "name": "James Taylor",
        "email": "james.taylor@example.com",
        "phone": "+1-202-555-0118",
        "city": "Dallas",
      },
      {
        "id": 10,
        "name": "Patricia Anderson",
        "email": "patricia.anderson@example.com",
        "phone": "+1-202-555-0119",
        "city": "San Jose",
      },
      {
        "id": 11,
        "name": "Christopher Thomas",
        "email": "christopher.thomas@example.com",
        "phone": "+1-202-555-0120",
        "city": "Austin",
      },
      {
        "id": 12,
        "name": "Barbara Jackson",
        "email": "barbara.jackson@example.com",
        "phone": "+1-202-555-0121",
        "city": "Jacksonville",
      },
      {
        "id": 13,
        "name": "Daniel White",
        "email": "daniel.white@example.com",
        "phone": "+1-202-555-0122",
        "city": "Fort Worth",
      },
      {
        "id": 14,
        "name": "Elizabeth Harris",
        "email": "elizabeth.harris@example.com",
        "phone": "+1-202-555-0123",
        "city": "Columbus",
      },
      {
        "id": 15,
        "name": "Matthew Martin",
        "email": "matthew.martin@example.com",
        "phone": "+1-202-555-0124",
        "city": "Charlotte",
      },
      {
        "id": 16,
        "name": "Jennifer Thompson",
        "email": "jennifer.thompson@example.com",
        "phone": "+1-202-555-0125",
        "city": "San Francisco",
      },
      {
        "id": 17,
        "name": "Anthony Garcia",
        "email": "anthony.garcia@example.com",
        "phone": "+1-202-555-0126",
        "city": "Indianapolis",
      },
      {
        "id": 18,
        "name": "Susan Martinez",
        "email": "susan.martinez@example.com",
        "phone": "+1-202-555-0127",
        "city": "Seattle",
      },
      {
        "id": 19,
        "name": "Charles Robinson",
        "email": "charles.robinson@example.com",
        "phone": "+1-202-555-0128",
        "city": "Denver",
      },
      {
        "id": 20,
        "name": "Mary Clark",
        "email": "mary.clark@example.com",
        "phone": "+1-202-555-0129",
        "city": "Washington",
      }
    ];

    _userList = jsonData.map((e) => UserModel.fromJson(e)).toList();
    emit(UserLoaded(_userList));
  }

  void _onEditUser(EditUser event, Emitter<UserState> emit) {
    final index = _userList.indexWhere((u) => u.id == event.updatedUser.id);
    if (index != -1) {
      _userList[index] = event.updatedUser;
      emit(UserLoaded(List.from(_userList)));
    }
  }


}
