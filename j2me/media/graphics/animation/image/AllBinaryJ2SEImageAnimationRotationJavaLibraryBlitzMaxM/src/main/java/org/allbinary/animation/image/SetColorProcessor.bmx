' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ModifierBaseProcessor ImageModifierUtil Image BasicColor

Type SetColorProcessor Extends ModifierBaseProcessor

    Method jinit_SetColorProcessor:SetColorProcessor()
        Self.jinit_ModifierBaseProcessor()
        Return Self
    End Method
    

    Method updateColor(imageModifierUtil_l:ImageModifierUtil, originalImage:Image, imageToShow:Image, index:Int, basicColor_l:BasicColor)
        imageModifierUtil_l.setColor(originalImage, imageToShow, index, basicColor_l)
    End Method
End Type

Type SetColorProcessor_S
    Global jinst:SetColorProcessor_S
    Field instanceC:SetColorProcessor

    Function jc:SetColorProcessor_S()
        If jinst = Null Then
            jinst = New SetColorProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New SetColorProcessor.jinit_SetColorProcessor()
    End Method
    

    Function getInstance:SetColorProcessor()
        Return SetColorProcessor_S.jc().instanceC
    End Function
End Type

