' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageModifierUtil Image

Type AlphaBaseProcessor Extends JObject

    Method jinit_AlphaBaseProcessor:AlphaBaseProcessor()
        Return Self
    End Method
    

    Method setAlpha(imageModifierUtil_l:ImageModifierUtil, originalImage:Image, imageToShow:Image, alpha:Int)
    End Method
End Type

Type AlphaBaseProcessor_S
    Global jinst:AlphaBaseProcessor_S
    Field instance:AlphaBaseProcessor

    Function jc:AlphaBaseProcessor_S()
        If jinst = Null Then
            jinst = New AlphaBaseProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AlphaBaseProcessor.jinit_AlphaBaseProcessor()
    End Method
    

    Function getInstance:AlphaBaseProcessor()
        Return AlphaBaseProcessor_S.jc().instance
    End Function
End Type

