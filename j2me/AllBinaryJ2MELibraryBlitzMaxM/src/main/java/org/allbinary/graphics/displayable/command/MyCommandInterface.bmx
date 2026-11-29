' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.command
' juses Command

Interface MyCommandInterface
    Method addCommand(command_l:Command)
    Method removeAllCommands()
End Interface

Type MyCommandInterface_S
    Global jinst:MyCommandInterface_S

    Function jc:MyCommandInterface_S()
        If jinst = Null Then
            jinst = New MyCommandInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

