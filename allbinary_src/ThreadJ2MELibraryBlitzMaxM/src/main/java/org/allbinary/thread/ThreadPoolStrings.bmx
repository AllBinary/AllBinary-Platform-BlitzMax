' Generated Code Do Not Modify
' package org.allbinary.thread
' juses

Type ThreadPoolStrings Extends JObject
    Field ADD_TASK:String
    Field START_TASK:String
    Field COMPLETE_TASK:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ThreadPoolStrings()
        Self.ADD_TASK = "addTask"
        Self.START_TASK = "Started Task: "
        Self.COMPLETE_TASK = "Completed Task: "
    End Method

    Method jinit_ThreadPoolStrings:ThreadPoolStrings()
        Self.jfields_ThreadPoolStrings()
        Return Self
    End Method
End Type

Type ThreadPoolStrings_S
    Global jinst:ThreadPoolStrings_S
    Field instance:ThreadPoolStrings

    Function jc:ThreadPoolStrings_S()
        If jinst = Null Then
            jinst = New ThreadPoolStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ThreadPoolStrings.jinit_ThreadPoolStrings()
    End Method
    

    Function getInstance:ThreadPoolStrings()
        Return ThreadPoolStrings_S.jc().instance
    End Function
End Type

