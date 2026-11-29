' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item
' juses TableMappingInterface Money

Interface ItemInterface Extends TableMappingInterface
    Method setId(itemId:String)
    Method setNumber(number:String)
    Method setInBaskets(value:String)
    Method setWeight(value:String)
    Method setEnabled(value:String)
    Method setNewOrUsed(value:String)
    Method setSummary(value:String)
    Method setDistributor(value:String)
    Method setIdUsedByDistributor(value:String)
    Method setProducedBy(value:String)
    Method setProductionDate(value:String)
    Method setStartProductionDate(value:String)
    Method setDescription(value:String)
    Method setKeywords(value:String)
    Method setCategory(value:String)
    Method setType(value:String)
    Method setSmallImage(value:String)
    Method setMediumImage(value:String)
    Method setLargeImage(value:String)
    Method setTimeEntered(value:String)
    Method setLastModified(value:String)
    Method setPrice(value:Money)
    Method setComment(value:String)
    Method setCustoms(value:String)
    Method setDownloads(value:String)
    Method setGroups(value:String)
    Method setOptions(value:String)
    Method setPermissions(value:String)
    Method setSpecials(value:String)
    Method getId:String()
    Method getNumber:String()
    Method getInBaskets:String()
    Method getWeight:String()
    Method getEnabled:String()
    Method getNewOrUsed:String()
    Method getSummary:String()
    Method getDistributor:String()
    Method getIdUsedByDistributor:String()
    Method getProducedBy:String()
    Method getProductionDate:String()
    Method getStartProductionDate:String()
    Method getDescription:String()
    Method getKeywords:String()
    Method getCategory:String()
    Method getType:String()
    Method getSmallImage:String()
    Method getMediumImage:String()
    Method getLargeImage:String()
    Method getTimeEntered:String()
    Method getLastModified:String()
    Method getPrice:Money()
    Method getComment:String()
    Method getCustoms:String()
    Method getDownloads:String()
    Method getGroups:String()
    Method getOptions:String()
    Method getPermissions:String()
    Method getSpecials:String()
    Method getTotal:Money()
End Interface

Type ItemInterface_S
    Global jinst:ItemInterface_S

    Function jc:ItemInterface_S()
        If jinst = Null Then
            jinst = New ItemInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

