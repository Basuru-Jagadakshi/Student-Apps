import ballerina/graphql;

public isolated client class GraphqlClient {
    final graphql:Client graphqlClient;
    public isolated function init(string serviceUrl, ConnectionConfig config = {}) returns graphql:ClientError? {
        graphql:ClientConfiguration graphqlClientConfig = {timeout: config.timeout, forwarded: config.forwarded, poolConfig: config.poolConfig, compression: config.compression, circuitBreaker: config.circuitBreaker, retryConfig: config.retryConfig, validation: config.validation};
        do {
            if config.http1Settings is ClientHttp1Settings {
                ClientHttp1Settings settings = check config.http1Settings.ensureType(ClientHttp1Settings);
                graphqlClientConfig.http1Settings = {...settings};
            }
            if config.cache is graphql:CacheConfig {
                graphqlClientConfig.cache = check config.cache.ensureType(graphql:CacheConfig);
            }
            if config.responseLimits is graphql:ResponseLimitConfigs {
                graphqlClientConfig.responseLimits = check config.responseLimits.ensureType(graphql:ResponseLimitConfigs);
            }
            if config.secureSocket is graphql:ClientSecureSocket {
                graphqlClientConfig.secureSocket = check config.secureSocket.ensureType(graphql:ClientSecureSocket);
            }
            if config.proxy is graphql:ProxyConfig {
                graphqlClientConfig.proxy = check config.proxy.ensureType(graphql:ProxyConfig);
            }
        } on fail var e {
            return <graphql:ClientError>error("GraphQL Client Error", e, body = ());
        }
        graphql:Client clientEp = check new (serviceUrl, graphqlClientConfig);
        self.graphqlClient = clientEp;
    }
    remote isolated function GetClassList() returns GetClassListResponse|graphql:ClientError {
        string query = string `query GetClassList {class_list {class_id class_name}}`;
        map<anydata> variables = {};
        json graphqlResponse = check self.graphqlClient->executeWithType(query, variables);
        return <GetClassListResponse> check performDataBinding(graphqlResponse, GetClassListResponse);
    }
    remote isolated function GetClassById(int id) returns GetClassByIdResponse|graphql:ClientError {
        string query = string `query GetClassById($id:Int!) {class_by_id(class_id:$id) {class_id class_name}}`;
        map<anydata> variables = {"id": id};
        json graphqlResponse = check self.graphqlClient->executeWithType(query, variables);
        return <GetClassByIdResponse> check performDataBinding(graphqlResponse, GetClassByIdResponse);
    }
    remote isolated function AddClass(Class 'class) returns AddClassResponse|graphql:ClientError {
        string query = string `mutation AddClass($class:Class!) {add_class(classRecord:$class) {class_id class_name}}`;
        map<anydata> variables = {"class": 'class};
        json graphqlResponse = check self.graphqlClient->executeWithType(query, variables);
        return <AddClassResponse> check performDataBinding(graphqlResponse, AddClassResponse);
    }
    remote isolated function UpdateClass(Class 'class) returns UpdateClassResponse|graphql:ClientError {
        string query = string `mutation UpdateClass($class:Class!) {update_class(classRecord:$class) {class_id class_name}}`;
        map<anydata> variables = {"class": 'class};
        json graphqlResponse = check self.graphqlClient->executeWithType(query, variables);
        return <UpdateClassResponse> check performDataBinding(graphqlResponse, UpdateClassResponse);
    }
    remote isolated function DeleteClass(int id) returns json|error {
        string query = string `mutation deleteClass($id: Int!){ delete_class(class_id: $id) }`;
        map<anydata> variables = {"id": id};
        json graphqlResponse = check self.graphqlClient->executeWithType(query, variables);
        map<json> responseMap = <map<json>>graphqlResponse;
        json responseData = responseMap.get("data");
        json|error rowCount = check responseData.delete_class;
        return rowCount;
    }
    remote isolated function GetStudentList() returns GetStudentListResponse|graphql:ClientError {
        string query = string `query GetStudentList {student_list {student_id student_name age class_details {class_id class_name}}}`;
        map<anydata> variables = {};
        json graphqlResponse = check self.graphqlClient->executeWithType(query, variables);
        return <GetStudentListResponse> check performDataBinding(graphqlResponse, GetStudentListResponse);
    }
    remote isolated function GetStudentById(int id) returns GetStudentByIdResponse|graphql:ClientError {
        string query = string `query GetStudentById($id:Int!) {student_by_id(student_id:$id) {student_id student_name age class_details {class_id class_name}}}`;
        map<anydata> variables = {"id": id};
        json graphqlResponse = check self.graphqlClient->executeWithType(query, variables);
        return <GetStudentByIdResponse> check performDataBinding(graphqlResponse, GetStudentByIdResponse);
    }
    remote isolated function AddStudent(Student student) returns AddStudentResponse|graphql:ClientError {
        string query = string `mutation AddStudent($student:Student!) {add_student(studentRecord:$student) {student_id student_name age class_id}}`;
        map<anydata> variables = {"student": student};
        json graphqlResponse = check self.graphqlClient->executeWithType(query, variables);
        return <AddStudentResponse> check performDataBinding(graphqlResponse, AddStudentResponse);
    }
    remote isolated function UpdateStudent(Student student) returns UpdateStudentResponse|graphql:ClientError {
        string query = string `mutation UpdateStudent($student:Student!) {update_student(studentRecord:$student) {student_id student_name age class_id}}`;
        map<anydata> variables = {"student": student};
        json graphqlResponse = check self.graphqlClient->executeWithType(query, variables);
        return <UpdateStudentResponse> check performDataBinding(graphqlResponse, UpdateStudentResponse);
    }
    remote isolated function DeleteStudent(int id) returns json|error {
        string query = string `mutation deleteStudent($id: Int!){ delete_student(student_id: $id) }`;
        map<anydata> variables = {"id": id};
        json graphqlResponse = check self.graphqlClient->executeWithType(query, variables);
        map<json> responseMap = <map<json>>graphqlResponse;
        json responseData = responseMap.get("data");
        json|error rowCount = check responseData.delete_student;
        return rowCount;
    }
}
