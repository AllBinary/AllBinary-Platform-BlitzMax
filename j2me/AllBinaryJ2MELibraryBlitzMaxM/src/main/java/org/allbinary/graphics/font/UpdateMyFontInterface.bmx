' Generated Code Do Not Modify
' package org.allbinary.graphics.font
' juses Graphics

Interface UpdateMyFontInterface
    Method updateMeasurement(graphics_l:Graphics)
End Interface

Type UpdateMyFontInterface_S
    Global jinst:UpdateMyFontInterface_S

    Function jc:UpdateMyFontInterface_S()
        If jinst = Null Then
            jinst = New UpdateMyFontInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

