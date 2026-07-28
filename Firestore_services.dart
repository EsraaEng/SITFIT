import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreServices  {
final CollectionReference usersdata = FirebaseFirestore.instance.collection("usersdata");
final CollectionReference Strechingvideos = FirebaseFirestore.instance.collection("Strechingvideos");

Stream <DocumentSnapshot> getuserdata ({ required String userID}){
  return usersdata.doc(userID).snapshots();
}
  Future<void> updateUserData({
    required String userId,
    String? name,
    String? profileImg,
    double? height,
    double? weight,
    String? chairType,
    int? sittingHoursPerDay,
    bool? hasBackProblem,
  }) async {
    try {
     
      Map<String, dynamic> dataToUpdate = {};

      if (name != null) dataToUpdate['name'] = name;
      if (profileImg != null) dataToUpdate['profileImg'] = profileImg;
      if (height != null) dataToUpdate['height'] = height;
      if (weight != null) dataToUpdate['weight'] = weight;
      if (chairType != null) dataToUpdate['chairType'] = chairType;
      if (sittingHoursPerDay != null) dataToUpdate['sittingHoursPerDay'] = sittingHoursPerDay;
      if (hasBackProblem != null) dataToUpdate['hasBackProblem'] = hasBackProblem;

      dataToUpdate['updatedAt'] = FieldValue.serverTimestamp();

    
      if (dataToUpdate.isNotEmpty) {
        await usersdata.doc(userId).update(dataToUpdate);
      }
    } catch (e) {
      print("Error updating profile: $e");
    }
  }

 Future<void> addUserData({
    required String userId,
    required String name,
    String? profileImg,
    required double height,
    required double weight,
    required String chairType,
    required int sittingHoursPerDay,
    required bool hasBackProblem,
  }) async {
    try {
     
      Map<String, dynamic> dataToUpdate = {};
       dataToUpdate['name'] = name;
       dataToUpdate['profileImg'] = profileImg;
       dataToUpdate['height'] = height;
       dataToUpdate['weight'] = weight;
       dataToUpdate['chairType'] = chairType;
       dataToUpdate['sittingHoursPerDay'] = sittingHoursPerDay;
       dataToUpdate['hasBackProblem'] = hasBackProblem;
       dataToUpdate['updatedAt'] = FieldValue.serverTimestamp();

    
      if (dataToUpdate.isNotEmpty) {
  await usersdata.doc(userId).set(
    dataToUpdate, 
    SetOptions(merge: true),
  );
}
    } catch (e) {
      print("Error adding profile: $e");
    }
  } 
}