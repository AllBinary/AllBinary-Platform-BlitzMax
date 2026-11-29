' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PCGameInputMapping DesktopDefaultGameInputMapping InputToGameKeyMapping

Type DesktopGameInputMapping Extends PCGameInputMapping

    Method jinit_DesktopGameInputMapping:DesktopGameInputMapping()
        Self.jinit_PCGameInputMapping()
        Return Self
    End Method
    

    Method getDefault:InputToGameKeyMapping()
        Return New DesktopDefaultGameInputMapping.jinit_DesktopDefaultGameInputMapping().getInputMapping()
    End Method
End Type

Type DesktopGameInputMapping_S
    Global jinst:DesktopGameInputMapping_S

    Function jc:DesktopGameInputMapping_S()
        If jinst = Null Then
            jinst = New DesktopGameInputMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

