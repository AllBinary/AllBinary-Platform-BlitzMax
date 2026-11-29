' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageModifierUtil Image BasicColor

Type ModifierBaseProcessor Extends JObject

    Method jinit_ModifierBaseProcessor:ModifierBaseProcessor()
        Return Self
    End Method
    

    Method updateColor(imageModifierUtil_l:ImageModifierUtil, originalImage:Image, imageToShow:Image, index:Int, basicColor_l:BasicColor)
    End Method
    

    Method updateAlpha(imageModifierUtil_l:ImageModifierUtil, originalImage:Image, imageToShow:Image, index:Int, alpha:Int)
    End Method
End Type

Type ModifierBaseProcessor_S
    Global jinst:ModifierBaseProcessor_S
    Field instance:ModifierBaseProcessor

    Function jc:ModifierBaseProcessor_S()
        If jinst = Null Then
            jinst = New ModifierBaseProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ModifierBaseProcessor.jinit_ModifierBaseProcessor()
    End Method
    

    Function getInstance:ModifierBaseProcessor()
        Return ModifierBaseProcessor_S.jc().instance
    End Function
End Type

