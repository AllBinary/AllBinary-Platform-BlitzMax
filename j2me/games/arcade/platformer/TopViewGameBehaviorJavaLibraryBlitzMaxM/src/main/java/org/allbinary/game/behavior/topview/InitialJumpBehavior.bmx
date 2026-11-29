' Generated Code Do Not Modify
' package org.allbinary.game.behavior.topview
' juses

Type InitialJumpBehavior Extends JObject

    Method jinit_InitialJumpBehavior:InitialJumpBehavior()
        Return Self
    End Method
    

    Method process()
    End Method
End Type

Type InitialJumpBehavior_S
    Global jinst:InitialJumpBehavior_S

    Function jc:InitialJumpBehavior_S()
        If jinst = Null Then
            jinst = New InitialJumpBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

