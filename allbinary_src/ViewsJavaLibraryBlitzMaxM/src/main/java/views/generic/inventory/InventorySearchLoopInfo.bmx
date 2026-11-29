' Generated Code Do Not Modify
' package views.generic.inventory
' juses StringMaker

Type InventorySearchLoopInfo Extends JObject
    Field lastPage:Int
    Field currentPage:Int
    Field numberOfResultsOnCurrentPage:Int
    Field numberOfResults:Int
    Field CURRENT_InventorySearchLoopInfo:String
    Field NUM_InventorySearchLoopInfo:String
    Field LAST_InventorySearchLoopInfo:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventorySearchLoopInfo()
        Self.lastPage = -1
        Self.currentPage = -1
        Self.numberOfResultsOnCurrentPage = 0
        Self.numberOfResults = 0
        Self.CURRENT_InventorySearchLoopInfo = "current: "
        Self.NUM_InventorySearchLoopInfo = " num: "
        Self.LAST_InventorySearchLoopInfo = " last: "
    End Method

    Method jinit_InventorySearchLoopInfo:InventorySearchLoopInfo()
        Self.jfields_InventorySearchLoopInfo()
        Return Self
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.CURRENT_InventorySearchLoopInfo)
        stringBuffer.appendint(Self.currentPage)
        stringBuffer.append(Self.NUM_InventorySearchLoopInfo)
        stringBuffer.appendint(Self.numberOfResults)
        stringBuffer.append(Self.LAST_InventorySearchLoopInfo)
        stringBuffer.appendint(Self.lastPage)
        Return stringBuffer.toString()
    End Method
End Type

Type InventorySearchLoopInfo_S
    Global jinst:InventorySearchLoopInfo_S

    Function jc:InventorySearchLoopInfo_S()
        If jinst = Null Then
            jinst = New InventorySearchLoopInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

