import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreServices  {
final CollectionReference usersdata = FirebaseFirestore.instance.collection("users");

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
}