' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Exception

Interface PopupMenuInterface
    Method popupMenu()
    Method closeMenu()
    Method toggleMenu()
End Interface

Type PopupMenuInterface_S
    Global jinst:PopupMenuInterface_S

    Function jc:PopupMenuInterface_S()
        If jinst = Null Then
            jinst = New PopupMenuInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

