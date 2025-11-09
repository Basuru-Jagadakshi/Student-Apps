import ballerina/http;
import ballerina/graphql;
import ballerina/log;

public function initClientConfig() returns ConnectionConfig{
    ConnectionConfig _clientConig = {};
    if (GLOBAL_DATA_USE_AUTH) {
        _clientConig.oauth2ClientCredentialsGrantConfig =  {
            tokenUrl: CHOREO_TOKEN_URL,
            clientId:GLOBAL_DATA_CLIENT_ID,
            clientSecret:GLOBAL_DATA_CLIENT_SECRET
        };
    } else { 
        _clientConig = {};
    }
    return _clientConig;
}

final GraphqlClient globalDataClient = check new (GLOBAL_DATA_API_URL,
    config = initClientConfig()
);

# A service representing a network-accessible API
# bound to port `9091`.
@http:ServiceConfig {
    cors: {
        allowOrigins: ["*"]
    }
}
service / on new http:Listener(9090){

    # A resource for generating greetings
    # + name - the input string name
    # + return - string name with hello message or error
    resource function get greeting(string name) returns string|error {
        // Send a response back to the caller.
        if name is "" {
            return error("name should not be empty!");
        }
        return "Hello, " + name;
    }


    //class methods
    resource function get classes() returns Class[]|error {
        GetClassListResponse|graphql:ClientError response =
            globalDataClient->GetClassList();

        if response is GetClassListResponse {
            Class[] list = [];
            foreach var c in response.class_list {
                Class|error cRec = c.cloneWithType(Class);
                if cRec is Class {
                    list.push(cRec);
                }
            }
            return list;
        } else {
            log:printError("Error fetching classes", response);
            return error("Failed to fetch class list: " + response.message());
        }
    }


     resource function get classes/[int id]() returns Class|error {
        GetClassByIdResponse|graphql:ClientError response =
            globalDataClient->GetClassById(id);

        if response is GetClassByIdResponse {
            return response.class_by_id.cloneWithType(Class);
        } else {
            return error("Error fetching class by ID: " + response.message());
        }
    }




    // resource function get classes/[int id]() returns Class|ErrorDetailClass|error {

    //     GetClassByIdResponse|graphql:ClientError response =
    //         globalDataClient->GetClassById(id);

    //     if response is GetClassByIdResponse {
    //         return check response.class_by_id.cloneWithType(Class);
    //     } else {
    //         return <ErrorDetailClass>{body: { message: "Error fetching class by ID" }};
    //     }
    // }


    resource function post classes(@http:Payload Class c) returns Class|error {
        AddClassResponse|graphql:ClientError response =
            globalDataClient->AddClass(c);

        if response is AddClassResponse {
            return response.add_class.cloneWithType(Class);
        } else {
            return error("Error adding class: " + response.message());
        }
    }



    resource function put classes(@http:Payload Class c) returns Class|error {
        UpdateClassResponse|graphql:ClientError response =
            globalDataClient->UpdateClass(c);

        if response is UpdateClassResponse {
            return response.update_class.cloneWithType(Class);
        } else {
            return error("Error updating class: " + response.message());
        }
    }



    resource function delete classes/[int id]() returns json|error {
        json|error res = globalDataClient->DeleteClass(id);
        return res;
    }



    //student methods

    resource function get students() returns Student[]|error {
        GetStudentListResponse|graphql:ClientError response =
            globalDataClient->GetStudentList();

        if response is GetStudentListResponse {
            Student[] list = [];
            foreach var s in response.student_list {
                Student|error sRec = s.cloneWithType(Student);
                if sRec is Student {
                    list.push(sRec);
                }
            }
            return list;
        } else {
            log:printError("Error fetching students", response);
            return error("Failed to fetch student list: " + response.message());
        }
    }



    // resource function get students() returns Student[]|error|ErrorDetailClass {
    //     GetStudentListResponse|graphql:ClientError response =
    //         globalDataClient->GetStudentList();

    //     if response is GetStudentListResponse {
    //         Student[] list = [];
    //         foreach var s in response.student_list {
    //             Student|error sRec = s.cloneWithType(Student);
    //             if sRec is Student {
    //                 list.push(sRec);
    //             }
    //         }
    //         return list;
    //     } else {
    //         log:printError("Error fetching students", response);
    //         return <ErrorDetailClass>{body: { message: "Error fetching students" }};
    //     }
    // }




    resource function get students/[int id]() returns Student|error {
        GetStudentByIdResponse|graphql:ClientError response =
            globalDataClient->GetStudentById(id);

        if response is GetStudentByIdResponse {
            return response.student_by_id.cloneWithType(Student);
        } else {
            return error("Error fetching student: " + response.message());
        }
    }


    resource function post students(@http:Payload Student s) returns Student|error {
        AddStudentResponse|graphql:ClientError response =
            globalDataClient->AddStudent(s);

        if response is AddStudentResponse {
            return response.add_student.cloneWithType(Student);
        } else {
            return error("Error adding student: " + response.message());
        }
    }


    resource function put students(@http:Payload Student s) returns Student|error {
        UpdateStudentResponse|graphql:ClientError response =
            globalDataClient->UpdateStudent(s);

        if response is UpdateStudentResponse {
            return response.update_student.cloneWithType(Student);
        } else {
            return error("Error updating student: " + response.message());
        }
    }

    resource function delete students/[int id]() returns json|error {
        json|error res = globalDataClient->DeleteStudent(id);
        return res;
    }

}


// import ballerina/io;

// public function main() {
//     io:println("Hello, World!");
// }
