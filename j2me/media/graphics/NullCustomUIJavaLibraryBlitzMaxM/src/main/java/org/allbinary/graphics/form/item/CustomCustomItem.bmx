' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses ABCustomItem UpdateMyFontInterface UpdateMyFontProcessor MyFontProcessor BasicColor Graphics

Type CustomCustomItem Extends ABCustomItem Implements UpdateMyFontInterface
    Field updateMyFontProcessor:MyFontProcessor
    Field myFontProcessor_t:MyFontProcessor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomCustomItem()
        Self.updateMyFontProcessor = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.myFontProcessor_t = Self.updateMyFontProcessor
    End Method
    

    Method jinit_CustomCustomItem:CustomCustomItem(label:String, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ABCustomItem(label, backgroundBasicColor, foregroundBasicColor)
        Self.jfields_CustomCustomItem()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
    End Method
End Type

Type CustomCustomItem_S
    Global jinst:CustomCustomItem_S

    Function jc:CustomCustomItem_S()
        If jinst = Null Then
            jinst = New CustomCustomItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

