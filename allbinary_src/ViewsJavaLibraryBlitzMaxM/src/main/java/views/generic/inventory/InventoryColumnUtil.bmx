' Generated Code Do Not Modify
' package views.generic.inventory
' juses LogUtil BasicItemData BasicArrayListD BasicArrayList HashMap StringValidationUtil InventoryEntity

Type InventoryColumnUtil Extends JObject
    Field logUtil_t:LogUtil
    Field basicItemData_t:BasicItemData

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventoryColumnUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method

    Method jinit_InventoryColumnUtil:InventoryColumnUtil()
        Self.jfields_InventoryColumnUtil()
        Return Self
    End Method
    

    Method getColumnWhereLike:BasicArrayList(inventoryEntity_l:InventoryEntity, category:String, column:String)
        Self.logUtil_t.putF("Start Category: " + category, Self, "getKeywords")
        Local keywords:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local vectorOfHashMaps:BasicArrayList = inventoryEntity_l.getAllRows()
        Local size:Int = vectorOfHashMaps.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local hashMap_l:HashMap = HashMap(vectorOfHashMaps.get(index))
            Local categoryName:String = String(hashMap_l.get(Self.basicItemData_t.CATEGORY))
            If (Not StringValidationUtil_S.getInstance().isEmpty(categoryName)) And (categoryName).StartsWith(category) Then
                keywords.add(hashMap_l.get(column))
            End If
                index :+ 1
            Wend
        End If
        Return keywords
    End Method
End Type

Type InventoryColumnUtil_S
    Global jinst:InventoryColumnUtil_S
    Field instance:InventoryColumnUtil

    Function jc:InventoryColumnUtil_S()
        If jinst = Null Then
            jinst = New InventoryColumnUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InventoryColumnUtil.jinit_InventoryColumnUtil()
    End Method
    

    Function getInstance:InventoryColumnUtil()
        Return InventoryColumnUtil_S.jc().instance
    End Function
End Type

