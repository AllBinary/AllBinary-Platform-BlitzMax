' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ModifierBaseProcessor ImageModifierUtil Image

Type AlphaProcessor Extends ModifierBaseProcessor

    Method jinit_AlphaProcessor:AlphaProcessor()
        Self.jinit_ModifierBaseProcessor()
        Return Self
    End Method
    

    Method updateAlpha(imageModifierUtil_l:ImageModifierUtil, originalImage:Image, imageToShow:Image, index:Int, alpha:Int)
        imageModifierUtil_l.setAlpha(originalImage, imageToShow, index, alpha)
    End Method
End Type

Type AlphaProcessor_S
    Global jinst:AlphaProcessor_S
    Field instanceC:AlphaProcessor

    Function jc:AlphaProcessor_S()
        If jinst = Null Then
            jinst = New AlphaProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New AlphaProcessor.jinit_AlphaProcessor()
    End Method
    

    Function getInstance:AlphaProcessor()
        Return AlphaProcessor_S.jc().instanceC
    End Function
End Type

