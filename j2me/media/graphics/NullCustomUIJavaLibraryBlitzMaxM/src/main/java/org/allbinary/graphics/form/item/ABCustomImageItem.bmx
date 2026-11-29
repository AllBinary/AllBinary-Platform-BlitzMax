' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses ABCustomItem Image BasicColor Exception NullImage

Type ABCustomImageItem Extends ABCustomItem
    Field yOffset:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ABCustomImageItem()
        Self.yOffset = 0
    End Method
    

    Method jinit_ABCustomImageItem:ABCustomImageItem(label:String, image_l:Image, layout:Int, altText:String, basicColor_l:BasicColor, yOffset:Int)
        Self.jinit_ABCustomItem(label, basicColor_l, basicColor_l)
        Self.jfields_ABCustomImageItem()
        Return Self
    End Method
    

    Method getImage:Image()
        Return NullImage_S.jc().NULL_IMAGE
    End Method
End Type

Type ABCustomImageItem_S
    Global jinst:ABCustomImageItem_S

    Function jc:ABCustomImageItem_S()
        If jinst = Null Then
            jinst = New ABCustomImageItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

