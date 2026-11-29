' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PaintableInterface

Interface TestInputInterface Extends PaintableInterface
    Method up()
    Method down()
    Method left()
    Method right()
    Method strafeLeft()
    Method strafeRight()
End Interface

Type TestInputInterface_S
    Global jinst:TestInputInterface_S

    Function jc:TestInputInterface_S()
        If jinst = Null Then
            jinst = New TestInputInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

