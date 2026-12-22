' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses NullUtil StringUtil BasicColorFactory BasicColor Screen Graphics

Type ABCustomItem Extends JObject
    

    Method jinit_ABCustomItem:ABCustomItem(label:String, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Return Self
    End Method
    

    Method setOwner(owner:Screen)
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
    End Method
    

    Method paintUnselected(graphics_l:Graphics, x:Int, y:Int)
    End Method
    

    Method isFocusable:Int()
        Return False
    End Method
    

    Method getLabel:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method setLabel(label:String)
    End Method
    

    Method getHeight:Int()
        Return 0
    End Method
    

    Method setHeight(height:Int)
    End Method
    

    Method getValue:Float()
        Return 0.0:Float
    End Method
    

    Method setValue(value:Float)
    End Method
    

    Method getMinimumWidth:Int()
        Return 0
    End Method
    

    Method getMinimumHeight:Int()
        Return 0
    End Method
    

    Method preMeasurement(graphics_l:Graphics)
    End Method
End Type

Type ABCustomItem_S
    Global jinst:ABCustomItem_S
    Field NULL_CUSTOM_ITEM:Object

    Function jc:ABCustomItem_S()
        If jinst = Null Then
            jinst = New ABCustomItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_CUSTOM_ITEM = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getNullInstance:ABCustomItem()
        If ABCustomItem_S.jc().NULL_CUSTOM_ITEM = NullUtil_S.getInstance().NULL_OBJECT Then
            Local jhaN76088:String = StringUtil_S.getInstance().EMPTY_STRING; Local jhaN76112:BasicColor = BasicColorFactory_S.getInstance().BLACK; ABCustomItem_S.jc().NULL_CUSTOM_ITEM = New ABCustomItem.jinit_ABCustomItem(jhaN76088, jhaN76112, BasicColorFactory_S.getInstance().WHITE)
        End If
        Return ABCustomItem(ABCustomItem_S.jc().NULL_CUSTOM_ITEM)
    End Function
End Type

