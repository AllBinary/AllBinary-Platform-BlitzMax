' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ModifierBaseProcessor ImageModifierUtil Image BasicColor

Type ChangeColorProcessor Extends ModifierBaseProcessor

    Method jinit_ChangeColorProcessor:ChangeColorProcessor()
        Self.jinit_ModifierBaseProcessor()
        Return Self
    End Method
    

    Method updateColor(imageModifierUtil_l:ImageModifierUtil, originalImage:Image, imageToShow:Image, index:Int, basicColor_l:BasicColor)
        imageModifierUtil_l.changeColor(originalImage, imageToShow, index, basicColor_l)
    End Method
End Type

Type ChangeColorProcessor_S
    Global jinst:ChangeColorProcessor_S
    Field instanceC:ChangeColorProcessor

    Function jc:ChangeColorProcessor_S()
        If jinst = Null Then
            jinst = New ChangeColorProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New ChangeColorProcessor.jinit_ChangeColorProcessor()
    End Method
    

    Function getInstance:ChangeColorProcessor()
        Return ChangeColorProcessor_S.jc().instanceC
    End Function
End Type

