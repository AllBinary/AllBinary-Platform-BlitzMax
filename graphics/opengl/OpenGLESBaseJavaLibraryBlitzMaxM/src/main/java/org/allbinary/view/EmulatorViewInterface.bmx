' Generated Code Do Not Modify
' package org.allbinary.view
' juses MIDlet Displayable

Interface EmulatorViewInterface
    Method setMidlet(midlet_l:MIDlet)
    Method onEmulatorInitComplete(midletActivity:Object)
    Method onSetDisplayable(displayable_l:Displayable)
End Interface

Type EmulatorViewInterface_S
    Global jinst:EmulatorViewInterface_S

    Function jc:EmulatorViewInterface_S()
        If jinst = Null Then
            jinst = New EmulatorViewInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

