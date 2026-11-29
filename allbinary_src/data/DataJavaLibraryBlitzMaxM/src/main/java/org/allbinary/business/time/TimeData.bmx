' Generated Code Do Not Modify
' package org.allbinary.business.time
' juses

Type TimeData Extends JObject
    Field NAME:String
    Field START:String
    Field END_:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TimeData()
        Self.NAME = "TIME_NAME"
        Self.START = "TIME_START"
        Self.END_ = "TIME_END"
    End Method
    

    Method jinit_TimeData:TimeData()
        Self.jfields_TimeData()
        Return Self
    End Method
End Type

Type TimeData_S
    Global jinst:TimeData_S
    Field instance:TimeData

    Function jc:TimeData_S()
        If jinst = Null Then
            jinst = New TimeData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TimeData.jinit_TimeData()
    End Method
    

    Function getInstance:TimeData()
        Return TimeData_S.jc().instance
    End Function
End Type

