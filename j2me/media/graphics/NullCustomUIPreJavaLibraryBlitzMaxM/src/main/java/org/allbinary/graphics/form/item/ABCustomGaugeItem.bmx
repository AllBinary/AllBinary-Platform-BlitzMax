' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses ABCustomItem StringUtil BasicColorFactory BasicColor

Type ABCustomGaugeItem Extends ABCustomItem
    

    Method jinit_ABCustomGaugeItem:ABCustomGaugeItem(label:String, maxValue:Int, initialValue:Int, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ABCustomItem(label, backgroundBasicColor, foregroundBasicColor)
        Return Self
    End Method
End Type

Type ABCustomGaugeItem_S
    Global jinst:ABCustomGaugeItem_S
    Field NULL_GAUGE_ITEM:ABCustomGaugeItem

    Function jc:ABCustomGaugeItem_S()
        If jinst = Null Then
            jinst = New ABCustomGaugeItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_GAUGE_ITEM = New ABCustomGaugeItem.jinit_ABCustomGaugeItem(StringUtil_S.getInstance().EMPTY_STRING, 1, 0, BasicColorFactory_S.getInstance().BLACK, BasicColorFactory_S.getInstance().WHITE)
    End Method
End Type

