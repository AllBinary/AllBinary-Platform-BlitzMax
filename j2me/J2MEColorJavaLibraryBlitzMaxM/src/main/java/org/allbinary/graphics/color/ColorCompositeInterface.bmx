' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses BasicColorCompositeSetterInterface BasicColor

Interface ColorCompositeInterface Extends BasicColorCompositeSetterInterface
    Method getBasicColorP:BasicColor()
End Interface

Type ColorCompositeInterface_S
    Global jinst:ColorCompositeInterface_S

    Function jc:ColorCompositeInterface_S()
        If jinst = Null Then
            jinst = New ColorCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

