' Generated Code Do Not Modify
' juses

Type BooleanTest Extends JObject

    Method jinit_BooleanTest:BooleanTest()
        Return Self
    End Method
End Type

Type BooleanTest_S
    Global jinst:BooleanTest_S

    Function jc:BooleanTest_S()
        If jinst = Null Then
            jinst = New BooleanTest_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

