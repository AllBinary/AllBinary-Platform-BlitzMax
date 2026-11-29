' Generated Code Do Not Modify
' package org.allbinary.logic.visual.theme
' juses TableMappingInterface

Interface ThemeInterface Extends TableMappingInterface
    Method getName:String()
    Method getPath:String()
    Method getPreviewImageName:String()
    Method getPreviewImagePath:String()
End Interface

Type ThemeInterface_S
    Global jinst:ThemeInterface_S

    Function jc:ThemeInterface_S()
        If jinst = Null Then
            jinst = New ThemeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

