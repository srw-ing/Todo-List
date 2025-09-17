import 'package:first_exam/controller/auth_controller.dart';
import 'package:first_exam/controller/todo_controller.dart';
import 'package:first_exam/controller/todolist_controller.dart';
import 'package:first_exam/model/user_model.dart';
import 'package:first_exam/screens/add_and_edit_screen.dart';
// import 'package:first_exam/screens/add_your_todo_screen.dart';
import 'package:first_exam/screens/sign_in_screen.dart';
// import 'package:first_exam/screens/your_todo_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:first_exam/config/color_config.dart';
import 'package:first_exam/controller/search_controller.dart' as search;
import 'package:first_exam/model/datetime_model.dart';

class ListAndSearch extends StatefulWidget {
  final UserModel user;
  const ListAndSearch({super.key, required this.user});

  @override
  State<ListAndSearch> createState() => _ListAndSearchState();
}

class _ListAndSearchState extends State<ListAndSearch> {
  final TodoController _todoController = TodoController();
  final search.SearchController searchController = search.SearchController();
  final TodolistController todolistController = TodolistController();
  final DatetimeModel datetimeModel = DatetimeModel();

  @override
  void initState() {
    super.initState();
    todolistController.addListener(_onTodoListChanged);
    todolistController.loadTodos();
  }

  void _onTodoListChanged() {
    if (mounted) {
      searchController.setAllItems(todolistController.state.todos);
      setState(() {});
    }
  }

  @override
  void dispose() {
    todolistController.removeListener(_onTodoListChanged);
    super.dispose();
  }

  Widget _buildHighlightedText(String text, String query, {int index = 0}) {
    if (query.trim().isEmpty) {
      return Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontFamily: 'Outfit',
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: colorsConfig[index % colorsConfig.length],
        ),
      );
    }

    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    final matchIndex = lowerText.indexOf(lowerQuery);

    if (matchIndex == -1) {
      return Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontFamily: 'Outfit',
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: colorsConfig[index % colorsConfig.length],
        ),
      );
    }

    return RichText(
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        children: [
          TextSpan(
            text: text.substring(0, matchIndex),
            style: TextStyle(
              fontFamily: 'Outfit',
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: colorsConfig[index % colorsConfig.length],
            ),
          ),
          TextSpan(
            text: text.substring(matchIndex, matchIndex + query.length),
            style: TextStyle(
              fontFamily: 'Outfit',
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: HexColor('#0D7A5C'),
              backgroundColor: HexColor('#0D7A5C').withValues(alpha: 0.2),
            ),
          ),
          TextSpan(
            text: text.substring(matchIndex + query.length),
            style: TextStyle(
              fontFamily: 'Outfit',
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: colorsConfig[index % colorsConfig.length],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHighlightedDescription(String text, String query) {
    if (query.trim().isEmpty) {
      return Text(
        text,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontFamily: 'Outfit',
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: HexColor('#666161').withValues(alpha: 0.68),
          height: 1.0,
        ),
      );
    }

    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    final matchIndex = lowerText.indexOf(lowerQuery);

    if (matchIndex == -1) {
      return Text(
        text,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontFamily: 'Outfit',
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: HexColor('#666161').withValues(alpha: 0.68),
          height: 1.0,
        ),
      );
    }

    return RichText(
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        children: [
          TextSpan(
            text: text.substring(0, matchIndex),
            style: TextStyle(
              fontFamily: 'Outfit',
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: HexColor('#666161').withValues(alpha: 0.68),
              height: 1.0,
            ),
          ),
          TextSpan(
            text: text.substring(matchIndex, matchIndex + query.length),
            style: TextStyle(
              fontFamily: 'Outfit',
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: HexColor('#0D7A5C'),
              backgroundColor: HexColor('#0D7A5C').withValues(alpha: 0.2),
              height: 1.0,
            ),
          ),
          TextSpan(
            text: text.substring(matchIndex + query.length),
            style: TextStyle(
              fontFamily: 'Outfit',
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: HexColor('#666161').withValues(alpha: 0.68),
              height: 1.0,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        toolbarHeight: 100,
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
        leadingWidth: double.infinity,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20, top: 20, right: 20),
          child: InkWell(
            onTap: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: HexColor('#FBFBFB'),
                isScrollControlled: true,
                useSafeArea: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                builder: (context) {
                  return SizedBox(
                    height: 251,
                    width: double.infinity,
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.only(top: 16),
                          child: Image.asset('assets/icons/bar.png'),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 26),
                          child: Text(
                            'SIGN OUT',
                            style: TextStyle(
                              fontFamily: 'Outfit',
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: HexColor('#473B1E'),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: Text(
                            'Do you want to log out?',
                            style: TextStyle(
                              fontFamily: 'Outfit',
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: HexColor('#473B1E'),
                            ),
                          ),
                        ),
                        SizedBox(height: 40),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 37),
                          child: InkWell(
                            onTap: () async {
                              Navigator.of(context).pop();
                              await AuthService.clearUserSession();
                              Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (context) => SignIn(),
                                ),
                                (route) => false,
                              );
                            },
                            borderRadius: BorderRadius.circular(16),
                            child: SizedBox(
                              width: double.infinity,
                              height: 60,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(width: 10),
                                  Image.asset('assets/icons/logout.png'),
                                  SizedBox(width: 8),
                                  Text(
                                    'Signout',
                                    style: TextStyle(
                                      fontFamily: 'Outfit',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: HexColor('#0D7A5C'),
                                    ),
                                  ),
                                  Spacer(),
                                  Image.asset('assets/icons/vector.png'),
                                  SizedBox(width: 10),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Image.asset('assets/icons/rectangle.png'),
                      ],
                    ),
                  );
                },
              );
            },
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: HexColor('#FBFBFB'),
                  child: Text(
                    widget.user.firstName.isNotEmpty
                        ? widget.user.firstName[0].toUpperCase()
                        : '',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: HexColor('#53CD9F'),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Hello!',
                        style: TextStyle(
                          fontFamily: 'Outfit',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      Builder(
                        builder: (context) {
                          final isPortrait =
                              MediaQuery.of(context).orientation ==
                              Orientation.portrait;
                          return Text(
                            '${widget.user.firstName} ${widget.user.lastName}',
                            maxLines: isPortrait ? 1 : 1,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false,
                            style: TextStyle(
                              fontFamily: 'Outfit',
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: Scaffold(
        body: Stack(
          children: [
            SafeArea(
              child: RefreshIndicator(
                onRefresh: todolistController.refreshTodos,
                color: HexColor('#0D7A5C'),
                backgroundColor: Colors.white,
                strokeWidth: 3.0,
                child: SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      SizedBox(height: 21),
                      SizedBox(
                        height: 59,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: SearchBar(
                            leading: Image.asset('assets/icons/search.png'),
                            hintText: 'Search........',
                            hintStyle: WidgetStateProperty.all(
                              TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: HexColor('#AEAEB2'),
                              ),
                            ),
                            textInputAction: TextInputAction.search,
                            backgroundColor: WidgetStateProperty.all(
                              Colors.white,
                            ),
                            shadowColor: WidgetStateProperty.all(Colors.black),
                            elevation: WidgetStateProperty.all(2),
                            shape: WidgetStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(15),
                              ),
                            ),
                            padding: WidgetStateProperty.all(
                              const EdgeInsets.only(left: 15),
                            ),
                            onChanged: (query) {
                              searchController.searchQuery = query;
                              searchController.filteredItem(query);
                              setState(() {});
                            },
                            onTapOutside: (event) {
                              FocusScope.of(context).unfocus();
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 21),
                      if (todolistController.state.hasError)
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.6,
                          child: Center(
                            child: Text(
                              'Failed to load todo list,\nCannot connect to the server,\nPlease try again.',
                              style: TextStyle(
                                fontFamily: 'Outfit',
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: HexColor('#473B1E'),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      else if (todolistController.state.todos.isEmpty)
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.6,
                          child: Center(
                            child: Text(
                              'No todo list!',
                              style: TextStyle(
                                fontFamily: 'Outfit',
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: HexColor('#473B1E'),
                              ),
                            ),
                          ),
                        )
                      else
                        (searchController.searchQuery.trim().isNotEmpty &&
                                searchController.filterItem.isEmpty)
                            ? SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.6,
                                child: Center(
                                  child: Text(
                                    'No match with the existing todo.',
                                    style: TextStyle(
                                      fontFamily: 'Outfit',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: HexColor('#473B1E'),
                                    ),
                                  ),
                                ),
                              )
                            : ListView.builder(
                                shrinkWrap: true, //
                                physics: NeverScrollableScrollPhysics(),
                                itemCount:
                                    (searchController.searchQuery
                                        .trim()
                                        .isNotEmpty
                                    ? searchController.filterItem.length
                                    : todolistController.state.todos.length),
                                itemBuilder: (context, index) {
                                  final todo =
                                      (searchController.searchQuery
                                          .trim()
                                          .isNotEmpty
                                      ? searchController.filterItem
                                      : todolistController.state.todos)[index];
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: InkWell(
                                      onTap: () async {
                                        final updated =
                                            await Navigator.of(context).push(
                                              MaterialPageRoute(
                                                // builder: (context) =>
                                                //     YourTodoScreen(
                                                //       todoModel: todo,
                                                //     ),
                                                builder: (context) =>
                                                    AddAndEditScreen(
                                                      todoModel: todo,
                                                    ),
                                              ),
                                            );
                                        if (updated == true) {
                                          await todolistController
                                              .refreshTodos();
                                        }
                                      },
                                      child: Card(
                                        margin: EdgeInsets.symmetric(
                                          horizontal: 20,
                                        ),
                                        child: Container(
                                          height: 130,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black.withValues(
                                                  alpha: 0.2,
                                                ),
                                                blurRadius: 6,
                                                offset: Offset(0, 0),
                                              ),
                                            ],
                                          ),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 10,
                                                  top: 23,
                                                ),
                                                child: SizedBox(
                                                  width: 25,
                                                  height: 25,
                                                  child: Image.asset(
                                                    (todo.userTodoListCompleted ==
                                                            'true')
                                                        ? 'assets/icons/check.png'
                                                        : 'assets/icons/noncheck.png',
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              Expanded(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: 21,
                                                      ),
                                                  child: Column(
                                                    // mainAxisAlignment:
                                                    //     MainAxisAlignment.center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      _buildHighlightedText(
                                                        todo.userTodoListTitle,
                                                        searchController
                                                            .searchQuery,
                                                        index: index,
                                                      ),
                                                      SizedBox(height: 1),
                                                      Text(
                                                        datetimeModel
                                                            .formatDateTime(
                                                              todo.userTodoListLastUpdate,
                                                            ),
                                                        style: TextStyle(
                                                          fontFamily: 'Outfit',
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color: HexColor(
                                                            '#D9D9D9',
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(height: 6),
                                                      _buildHighlightedDescription(
                                                        todo.userTodoListDesc,
                                                        searchController
                                                            .searchQuery,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  right: 13,
                                                  top: 5,
                                                ),
                                                child: InkWell(
                                                  onTap: () {
                                                    showModalBottomSheet(
                                                      context: context,
                                                      backgroundColor: HexColor(
                                                        '#FBFBFB',
                                                      ),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.vertical(
                                                              top:
                                                                  Radius.circular(
                                                                    16,
                                                                  ),
                                                            ),
                                                      ),
                                                      builder: (context) {
                                                        return SizedBox(
                                                          height: 251,
                                                          width:
                                                              double.infinity,
                                                          child: Column(
                                                            children: [
                                                              Container(
                                                                padding:
                                                                    EdgeInsets.only(
                                                                      top: 16,
                                                                    ),
                                                                child: Image.asset(
                                                                  'assets/icons/bar.png',
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height: 30,
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          37,
                                                                    ),
                                                                child: InkWell(
                                                                  onTap: () async {
                                                                    final updated = await Navigator.of(context).pushReplacement(
                                                                      MaterialPageRoute(
                                                                        // builder:
                                                                        //     (
                                                                        //       context,
                                                                        //     ) => YourTodoScreen(
                                                                        //       todoModel: todo,
                                                                        //     ),
                                                                        builder:
                                                                            (
                                                                              context,
                                                                            ) => AddAndEditScreen(
                                                                              todoModel: todo,
                                                                            ),
                                                                      ),
                                                                    );
                                                                    if (updated ==
                                                                        true) {
                                                                      await todolistController
                                                                          .refreshTodos();
                                                                    }
                                                                  },
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        16,
                                                                      ),
                                                                  child: SizedBox(
                                                                    width: double
                                                                        .infinity,
                                                                    height: 60,
                                                                    child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      children: [
                                                                        SizedBox(
                                                                          width:
                                                                              10,
                                                                        ),
                                                                        Image.asset(
                                                                          'assets/icons/edit.png',
                                                                        ),
                                                                        SizedBox(
                                                                          width:
                                                                              8,
                                                                        ),
                                                                        Text(
                                                                          'Edit',
                                                                          style: TextStyle(
                                                                            fontFamily:
                                                                                'Outfit',
                                                                            fontSize:
                                                                                16,
                                                                            fontWeight:
                                                                                FontWeight.w400,
                                                                            color: HexColor(
                                                                              '#0D7A5C',
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Spacer(),
                                                                        Image.asset(
                                                                          'assets/icons/vector.png',
                                                                        ),
                                                                        SizedBox(
                                                                          width:
                                                                              20,
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height: 10,
                                                              ),
                                                              Image.asset(
                                                                'assets/icons/rectangle.png',
                                                              ),
                                                              SizedBox(
                                                                height: 10,
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          37,
                                                                    ),
                                                                child: InkWell(
                                                                  onTap: () async {
                                                                    final delete = await showDialog<bool>(
                                                                      context:
                                                                          context,
                                                                      builder: (context) {
                                                                        return AlertDialog(
                                                                          title: const Text(
                                                                            'Delete todo?',
                                                                            style: TextStyle(
                                                                              fontFamily: 'Outfit',
                                                                              fontSize: 20,
                                                                              fontWeight: FontWeight.w500,
                                                                              color: Colors.black,
                                                                            ),
                                                                          ),
                                                                          content: const Text(
                                                                            'You want to delete todo.',
                                                                            style: TextStyle(
                                                                              fontFamily: 'Outfit',
                                                                              fontSize: 14,
                                                                              fontWeight: FontWeight.w400,
                                                                              color: Colors.black,
                                                                            ),
                                                                          ),
                                                                          actions: [
                                                                            TextButton(
                                                                              onPressed: () =>
                                                                                  Navigator.of(
                                                                                    context,
                                                                                  ).pop(
                                                                                    false,
                                                                                  ),
                                                                              child: Text(
                                                                                'Cancel',
                                                                                style: TextStyle(
                                                                                  fontFamily: 'Outfit',
                                                                                  fontSize: 16,
                                                                                  fontWeight: FontWeight.w500,
                                                                                  color: HexColor(
                                                                                    '#0D7A5C',
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            TextButton(
                                                                              onPressed: () =>
                                                                                  Navigator.of(
                                                                                    context,
                                                                                  ).pop(
                                                                                    true,
                                                                                  ),
                                                                              child: Text(
                                                                                'Delete',
                                                                                style: TextStyle(
                                                                                  fontFamily: 'Outfit',
                                                                                  fontSize: 16,
                                                                                  fontWeight: FontWeight.w500,
                                                                                  color: HexColor(
                                                                                    '#0D7A5C',
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        );
                                                                      },
                                                                    );
                                                                    if (delete !=
                                                                        true) {
                                                                      return;
                                                                    }
                                                                    final success = await _todoController.deleteTodo(
                                                                      todoId: todo
                                                                          .userTodoListId
                                                                          .toString(),
                                                                    );
                                                                    if (success) {
                                                                      await todolistController
                                                                          .refreshTodos();
                                                                      if (mounted) {
                                                                        Navigator.of(
                                                                          context,
                                                                        ).pop();
                                                                      }
                                                                    } else {
                                                                      if (mounted) {
                                                                        ScaffoldMessenger.of(
                                                                          context,
                                                                        ).showSnackBar(
                                                                          const SnackBar(
                                                                            content: Text(
                                                                              'Failed to delete todo',
                                                                            ),
                                                                          ),
                                                                        );
                                                                      }
                                                                    }
                                                                  },
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        16,
                                                                      ),
                                                                  child: SizedBox(
                                                                    width: double
                                                                        .infinity,
                                                                    height: 60,
                                                                    child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      children: [
                                                                        SizedBox(
                                                                          width:
                                                                              10,
                                                                        ),
                                                                        Image.asset(
                                                                          'assets/icons/delete.png',
                                                                        ),
                                                                        SizedBox(
                                                                          width:
                                                                              8,
                                                                        ),
                                                                        Text(
                                                                          'Delete',
                                                                          style: TextStyle(
                                                                            fontFamily:
                                                                                'Outfit',
                                                                            fontSize:
                                                                                16,
                                                                            fontWeight:
                                                                                FontWeight.w400,
                                                                            color: HexColor(
                                                                              '#0D7A5C',
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Spacer(),
                                                                        Image.asset(
                                                                          'assets/icons/vector.png',
                                                                        ),
                                                                        SizedBox(
                                                                          width:
                                                                              20,
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  },
                                                  child: SizedBox(
                                                    width: 25,
                                                    height: 25,
                                                    child: Icon(
                                                      Icons.more_horiz,
                                                      color: HexColor(
                                                        '#666161',
                                                      ).withValues(alpha: 0.68),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                    ],
                  ),
                ),
              ),
            ),
            PopScope(
              canPop: false,
              onPopInvoked: (didpop) async {
                if (didpop) return;
                await showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(
                      'Do you want to exit app?',
                      style: TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    content: Text(
                      'You want to exit app.',
                      style: TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(false);
                        },
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: HexColor('#0D7A5C'),
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          SystemNavigator.pop();
                        },
                        child: Text(
                          'Confirm',
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: HexColor('#0D7A5C'),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
              child: Center(),
            ),
            Positioned(
              right: 20,
              bottom: 18,
              child: InkWell(
                onTap: () async {
                  final result = await Navigator.of(context).push(
                    MaterialPageRoute(
                      // builder: (context) => AddYourTodoScreen(),
                      builder: (context) => AddAndEditScreen(),
                    ),
                  );
                  if (result == true) {
                    await todolistController.refreshTodos();
                  }
                },
                borderRadius: BorderRadius.circular(50),
                child: Container(
                  width: 66,
                  height: 66,
                  decoration: BoxDecoration(
                    color: HexColor('#0D7A5C'),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade400,
                        blurRadius: 4,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Image.asset('assets/icons/calendaradd.png'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
