// import ballerina/http;
// type ErrorDetailClass record {|
//     *http:BadRequest;
//     record {
//         string message;
//     } body;
// |};

public type Class record {
    int? class_id?;
    string class_name?;
};

public type Student record {
    string student_name?;
    int class_id?;
    int? student_id?;
    int age?;
};

public type GetClassListResponse record {|
    map<json?> __extensions?;
    record {|
        int? class_id;
        string? class_name;
    |}[] class_list;
|};

public type GetClassByIdResponse record {|
    map<json?> __extensions?;
    record {|
        int? class_id;
        string? class_name;
    |}? class_by_id;
|};

public type AddClassResponse record {|
    map<json?> __extensions?;
    record {|
        int? class_id;
        string? class_name;
    |}? add_class;
|};

public type UpdateClassResponse record {|
    map<json?> __extensions?;
    record {|
        int? class_id;
        string? class_name;
    |}? update_class;
|};

public type GetStudentListResponse record {|
    map<json?> __extensions?;
    record {|
        int? student_id;
        string? student_name;
        int? age;
        record {|
            int? class_id;
            string? class_name;
        |}? class_details;
    |}[] student_list;
|};

public type GetStudentByIdResponse record {|
    map<json?> __extensions?;
    record {|
        int? student_id;
        string? student_name;
        int? age;
        record {|
            int? class_id;
            string? class_name;
        |}? class_details;
    |}? student_by_id;
|};

public type AddStudentResponse record {|
    map<json?> __extensions?;
    record {|
        int? student_id;
        string? student_name;
        int? age;
        int? class_id;
    |}? add_student;
|};

public type UpdateStudentResponse record {|
    map<json?> __extensions?;
    record {|
        int? student_id;
        string? student_name;
        int? age;
        int? class_id;
    |}? update_student;
|};
