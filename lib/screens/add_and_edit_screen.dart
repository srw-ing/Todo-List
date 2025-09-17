import 'dart:async';
import 'dart:io';

import 'package:first_exam/config/typing_config.dart';
import 'package:first_exam/controller/auth_controller.dart';
import 'package:first_exam/controller/todo_controller.dart';
import 'package:first_exam/model/todo_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hexcolor/hexcolor.dart';

class AddAndEditScreen extends StatefulWidget {
  final TodoModel? todoModel;
  const AddAndEditScreen({super.key, this.todoModel});

  @override
  State<AddAndEditScreen> createState() => _AddAndEditScreenState();
}

class _AddAndEditScreenState extends State<AddAndEditScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  bool isSuccess = false;
  bool loading = false;

  int? userID;
  DateTime? lastUpdate;
  int? userTodoTypeId;

  @override
  void initState() {
    super.initState();
    // Edit
    if (widget.todoModel != null) {
      titleController.text = widget.todoModel!.userTodoListTitle;
      descriptionController.text = widget.todoModel!.userTodoListDesc;
      isSuccess = widget.todoModel!.userTodoListCompleted == 'true';
      userID = widget.todoModel!.userId;
      lastUpdate = widget.todoModel!.userTodoListLastUpdate;
      userTodoTypeId = widget.todoModel!.userTodoTypeId;
    }
  }

  Future<void> _save() async {
    final title = titleController.text.trim();
    final desc = descriptionController.text.trim();
    if (title.isEmpty || desc.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter title and description.')),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    int? userId = userID;
    if (userId == null) {
      final userData = await AuthService.getUserData();
      userId = userData?['user_id'];
      if (userId == null) {
        setState(() {
          loading = false;
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('User session not found.')));
        return;
      }
    }

    final todo = TodoModel(
      userTodoListId: widget.todoModel?.userTodoListId ?? 0,
      userTodoListTitle: title,
      userTodoListDesc: desc,
      userTodoListCompleted: isSuccess ? 'true' : 'false',
      userTodoListLastUpdate: lastUpdate ?? DateTime.now(),
      userId: userId,
      userTodoTypeId: userTodoTypeId ?? 1,
    );
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => PopScope(
        onPopInvoked: (didPop) => false,
        child: Center(
          child: RefreshIndicator(
            onRefresh: () async {
              await Future.delayed(Duration(seconds: 3));
            },
            child: SizedBox(
              height: 50,
              width: 50,
              child: CircularProgressIndicator(color: HexColor('#0D7A5C')),
            ),
          ),
        ),
      ),
    );

    final todoController = TodoController();
    try {
      final created = await todoController.createOrUpdateTodo(
        todo: todo,
        userTodoTypeId: widget.todoModel != null ? userTodoTypeId : null,
      );
      Navigator.of(context).pop();
      if (created == true) {
        Navigator.of(context).pop(true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save. Please try again.')),
        );
      }
    } on SocketException catch (_) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Cannot connect to the server, Please check your internet.',
          ),
          duration: Duration(seconds: 5),
        ),
      );
    } on TimeoutException catch (_) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Server not response, Please try again.'),
          duration: Duration(seconds: 5),
        ),
      );
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.todoModel != null;
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        toolbarHeight: 100,
        title: Padding(
          padding: EdgeInsets.only(top: 20),
          child: Text(
            isEdit ? 'Your Todo' : 'Add Your Todo',
            style: TextStyle(
              fontFamily: 'Outfit',
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [HexColor('#0D7A5C'), HexColor('#4CC599')],
            ),
          ),
        ),
        elevation: 4.0,
        shadowColor: Colors.black,
        leading: Padding(
          padding: EdgeInsets.only(left: 21, top: 20),
          child: InkWell(
            highlightColor: Colors.transparent,
            splashColor: Colors.transparent,
            onTap: () {
              Navigator.pop(context);
            },
            child: Image.asset(
              'assets/icons/arrowwhite.png',
              width: 40,
              height: 40,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: loading
                  ? Center(
                      // child: CircularProgressIndicator(
                      //   color: HexColor('#0D7A5C'),
                      // ),
                    )
                  : SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 21),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 20),
                            height: 59,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: HexColor(
                                    '#000000',
                                  ).withValues(alpha: 0.2),
                                  blurRadius: 6,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                            child: TextField(
                              controller: titleController,
                              textInputAction: TextInputAction.next,
                              inputFormatters: [NoSpaceBeginAndEnd()],
                              maxLength: 250,
                              maxLengthEnforcement:
                                  MaxLengthEnforcement.enforced,
                              decoration: InputDecoration(
                                counterText: '',
                                hintText: 'Title',
                                hintStyle: TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: HexColor(
                                    '#666161',
                                  ).withValues(alpha: 0.68),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 20),
                            height: 166,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: HexColor(
                                    '#000000',
                                  ).withValues(alpha: 0.2),
                                  blurRadius: 6,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                            child: TextField(
                              controller: descriptionController,
                              maxLines: null,
                              inputFormatters: [NoSpaceBeginAndEnd()],
                              onChanged: (value) {
                                final line = value.split('\n').length;
                                if (line > 5) {
                                  descriptionController.text = value
                                      .split('\n')
                                      .take(5)
                                      .join('\n');
                                  descriptionController
                                      .selection = TextSelection.fromPosition(
                                    TextPosition(
                                      offset: descriptionController.text.length,
                                    ),
                                  );
                                }
                              },
                              maxLength: 250,
                              decoration: InputDecoration(
                                counterText: '',
                                hintText: 'Description',
                                hintStyle: TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: HexColor(
                                    '#666161',
                                  ).withValues(alpha: 0.68),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 20),
                            height: 59,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: HexColor(
                                    '#000000',
                                  ).withValues(alpha: 0.2),
                                  blurRadius: 6,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                SizedBox(width: 17),
                                Text(
                                  'Success',
                                  style: TextStyle(
                                    fontFamily: 'Outfit',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: HexColor('#0D7A5C'),
                                  ),
                                ),
                                Spacer(),
                                SwitchTheme(
                                  data: SwitchThemeData(
                                    trackOutlineWidth: WidgetStatePropertyAll(
                                      0,
                                    ),
                                    trackOutlineColor: WidgetStatePropertyAll(
                                      Colors.transparent,
                                    ),
                                    thumbIcon: MaterialStatePropertyAll(
                                      Icon(null),
                                    ),
                                  ),
                                  child: Transform.scale(
                                    scale: 0.8,
                                    child: Switch(
                                      value: isSuccess,
                                      onChanged: (bool value) {
                                        setState(() {
                                          isSuccess = value;
                                        });
                                      },
                                      activeThumbColor: Colors.white,
                                      activeTrackColor: HexColor('#0D7A5C'),
                                      inactiveThumbColor: Colors.white,
                                      inactiveTrackColor: Colors.black
                                          .withValues(alpha: 0.17),
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.padded,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 17),
                              ],
                            ),
                          ),
                          SizedBox(height: 250),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 20),
                            height: 70,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              gradient: LinearGradient(
                                colors: [
                                  HexColor('#53CD9F'),
                                  HexColor('#0D7A5C'),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                            child: FilledButton(
                              onPressed: _save,
                              style: FilledButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                minimumSize: Size(double.infinity, 70),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              child: Text(
                                'Save',
                                style: TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
