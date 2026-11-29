' Generated Code Do Not Modify
' juses Assertions

Type AppTest Extends JObject

    Method jinit_AppTest:AppTest()
        Return Self
    End Method
    

    Method testAddition()
        Assertions_S.assertEquals(2, 1 + 1)
    End Method
    

    Method testStringEquality()
        Local expected:String = "Hello World!"
        Local actual:String = "Hello World!"
        Assertions_S.assertEquals(expected, actual)
    End Method
    

    Method testBooleanAssertions()
        Assertions_S.assertTrue(True)
        Assertions_S.assertFalse(False)
    End Method
End Type

Type AppTest_S
    Global jinst:AppTest_S

    Function jc:AppTest_S()
        If jinst = Null Then
            jinst = New AppTest_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

