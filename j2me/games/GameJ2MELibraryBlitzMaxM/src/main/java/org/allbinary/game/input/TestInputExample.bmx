' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses TestInputInterface Graphics

Type TestInputExample Extends JObject Implements TestInputInterface
    Field testValue_TestInputExample:Int

    Method jinit_TestInputExample:TestInputExample()
        Return Self
    End Method
    

    Method up()
    End Method
    

    Method down()
    End Method
    

    Method left()
        Self.testValue_TestInputExample :+ 1
    End Method
    

    Method right()
        Self.testValue_TestInputExample :- 1
    End Method
    

    Method strafeLeft()
    End Method
    

    Method strafeRight()
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
End Type

Type TestInputExample_S
    Global jinst:TestInputExample_S

    Function jc:TestInputExample_S()
        If jinst = Null Then
            jinst = New TestInputExample_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

