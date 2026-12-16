' Generated Code Do Not Modify
' package org.allbinary.string
' juses

Type CommonStrings Extends JObject
    Field EMPTY:String
    Field CREATE_IMAGE:String
    Field PLEASE_WAIT:String
    Field PLEASE_WAIT_FOR_SERVER:String
    Field PERIODS:String
    Field LOADING:String
    Field CONSTRUCTOR_t:String
    Field START:String
    Field END_:String
    Field EXCEPTION_t:String
    Field EXCEPTION_LABEL:String
    Field CLEANUP:String
    Field INIT:String
    Field CLOSE:String
    Field UP:String
    Field DOWN:String
    Field LEFT:String
    Field RIGHT:String
    Field DIRECTION_NAME:String[]
    Field CREATE:String
    Field REMOVE:String
    Field UPDATE:String
    Field DELETE__u6:String
    Field delete__u0:String
    Field LOAD:String
    Field SAVE:String
    Field ADD:String
    Field DROP:String
    Field INSERT:String
    Field VISIT:String
    Field START_METHOD_NAME:String
    Field END_METHOD_NAME:String
    Field GET:String
    Field PROCESS_t:String
    Field GET_INSTANCE:String
    Field GET_LIST:String
    Field RUN:String
    Field START_RUNNABLE:String
    Field RUNNING:String
    Field END_RUNNABLE:String
    Field DISABLE:String
    Field ENABLE:String
    Field SUCCESS:String
    Field FAILURE:String
    Field NOT_IMPLEMENTED:String
    Field UNKNOWN:String
    Field ON_EVENT:String
    Field IS_VALID:String
    Field TOSTRING:String
    Field ADD_LISTENER:String
    Field REMOVE_LISTENER:String
    Field SIZE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommonStrings()
        Self.EMPTY = "Empty"
        Self.CREATE_IMAGE = "createImage"
        Self.PLEASE_WAIT = "Please Wait"
        Self.PLEASE_WAIT_FOR_SERVER = "Please Wait Getting Data From Server..."
        Self.PERIODS = "..."
        Self.LOADING = "Loading..."
        Self.CONSTRUCTOR_t = "Constructor"
        Self.START = "Start"
        Self.END_ = "End"
        Self.EXCEPTION_t = "Exception"
        Self.EXCEPTION_LABEL = "Exception: "
        Self.CLEANUP = "cleanup"
        Self.INIT = "init"
        Self.CLOSE = "close"
        Self.UP = "up"
        Self.DOWN = "down"
        Self.LEFT = "left"
        Self.RIGHT = "right"
        Self.DIRECTION_NAME = [String(Self.DOWN), String(Self.LEFT), String(Self.RIGHT), String(Self.UP)]
        Self.CREATE = "Create"
        Self.REMOVE = "Remove"
        Self.UPDATE = "Update"
        Self.DELETE__u6 = "Delete"
        Self.delete__u0 = "delete"
        Self.LOAD = "load"
        Self.SAVE = "save"
        Self.ADD = "Add"
        Self.DROP = "Drop"
        Self.INSERT = "Insert"
        Self.VISIT = "visit"
        Self.START_METHOD_NAME = Self.START
        Self.END_METHOD_NAME = "end"
        Self.GET = "get"
        Self.PROCESS_t = "process"
        Self.GET_INSTANCE = "getInstance"
        Self.GET_LIST = "getList"
        Self.RUN = "run"
        Self.START_RUNNABLE = "Start Runnable"
        Self.RUNNING = "Running"
        Self.END_RUNNABLE = "End Runnable"
        Self.DISABLE = "disable"
        Self.ENABLE = "enable"
        Self.SUCCESS = "Command Success"
        Self.FAILURE = "Command Failed"
        Self.NOT_IMPLEMENTED = "Not Implemented"
        Self.UNKNOWN = "Unknown"
        Self.ON_EVENT = "onEvent"
        Self.IS_VALID = "isValid"
        Self.TOSTRING = "toString"
        Self.ADD_LISTENER = "addListener"
        Self.REMOVE_LISTENER = "removeListener"
        Self.SIZE = "size"
    End Method

    Method jinit_CommonStrings:CommonStrings()
        Self.jfields_CommonStrings()
        Return Self
    End Method
End Type

Type CommonStrings_S
    Global jinst:CommonStrings_S
    Field instance:CommonStrings

    Function jc:CommonStrings_S()
        If jinst = Null Then
            jinst = New CommonStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CommonStrings.jinit_CommonStrings()
    End Method
    

    Function getInstance:CommonStrings()
        Return CommonStrings_S.jc().instance
    End Function
End Type

