' Generated Code Do Not Modify
' package org.allbinary.view
' juses EmulatorViewInterface MIDlet Displayable

Type NullEmulatorView Extends JObject Implements EmulatorViewInterface

    Method jinit_NullEmulatorView:NullEmulatorView()
        Return Self
    End Method
    

    Method setMidlet(midlet_l:MIDlet)
    End Method
    

    Method onEmulatorInitComplete(midletActivity:Object)
    End Method
    

    Method onSetDisplayable(displayable_l:Displayable)
    End Method
End Type

Type NullEmulatorView_S
    Global jinst:NullEmulatorView_S
    Field NULL_EMULATOR_VIEW:NullEmulatorView

    Function jc:NullEmulatorView_S()
        If jinst = Null Then
            jinst = New NullEmulatorView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_EMULATOR_VIEW = New NullEmulatorView.jinit_NullEmulatorView()
    End Method
End Type

