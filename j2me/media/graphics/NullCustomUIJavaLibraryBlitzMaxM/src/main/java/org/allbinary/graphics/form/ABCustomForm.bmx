' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses CustomScreen LogUtil CommonStrings ABCustomItem BasicColor RuntimeException Graphics StringUtil

Type ABCustomForm Extends CustomScreen
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ABCustomForm()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_ABCustomForm:ABCustomForm(title:String, items:ABCustomItem[], backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_CustomScreen()
        Self.jfields_ABCustomForm()
        Return Self
    End Method
    

    Method getAllitems:ABCustomItem[]()
        Return New ABCustomItem[0]
    End Method
    

    Method size:Int()
        Return 0
    End Method
    

    Method setSelectedIndex(index:Int)
    End Method
    

    Method getSelectedIndex:Int()
        Return 0
    End Method
    

    Method deleteAll()
    End Method
    

    Method delete_(itemNum:Int)
    End Method
    

    Method append:Int(item:ABCustomItem)
        Return -1
    End Method
    

    Method insert(itemNum:Int, item:ABCustomItem)
    End Method
    

    Method set(itemNum:Int, item:ABCustomItem)
    End Method
    

    Method get:ABCustomItem(itemNum:Int)
        Return ABCustomItem_S.getNullInstance()
    End Method
    

    Method getWidth:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method getTitle:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
End Type

Type ABCustomForm_S
    Global jinst:ABCustomForm_S

    Function jc:ABCustomForm_S()
        If jinst = Null Then
            jinst = New ABCustomForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

