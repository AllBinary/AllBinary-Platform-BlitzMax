' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses ABCustomItem

Type CustomItemUtil Extends JObject
    Field CUSTOM_ITEM_ARRAY:ABCustomItem[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomItemUtil()
        Self.CUSTOM_ITEM_ARRAY = New ABCustomItem[0]
    End Method

    Method jinit_CustomItemUtil:CustomItemUtil()
        Self.jfields_CustomItemUtil()
        Return Self
    End Method
End Type

Type CustomItemUtil_S
    Global jinst:CustomItemUtil_S
    Field instance:CustomItemUtil

    Function jc:CustomItemUtil_S()
        If jinst = Null Then
            jinst = New CustomItemUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CustomItemUtil.jinit_CustomItemUtil()
    End Method
    

    Function getInstance:CustomItemUtil()
        Return CustomItemUtil_S.jc().instance
    End Function
End Type

