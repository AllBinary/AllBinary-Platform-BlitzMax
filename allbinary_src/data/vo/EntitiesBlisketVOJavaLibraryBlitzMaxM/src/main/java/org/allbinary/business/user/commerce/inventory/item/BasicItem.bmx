' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item
' juses ItemInterface LogUtil CommonStrings BasicItemData Money LogConfigTypes LogConfigTypeFactory EntryData HashMap MoneyException StringUtil ProductIdGenerator CommonPhoneStrings Exception StringValidationUtil JInteger StdUtil Calendar JLong BasicArrayListD BasicArrayList

Type BasicItem Extends JObject Implements ItemInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field basicItemData_t:BasicItemData
    Field itemId:String
    Field number:String
    Field inBaskets:String
    Field weight:String
    Field enabled:String
    Field newOrUsed:String
    Field summary:String
    Field distributor:String
    Field idUsedByDistributor:String
    Field producedBy:String
    Field productionDate:String
    Field startProductionDate:String
    Field description:String
    Field keywords:String
    Field category:String
    Field type_:String
    Field smallImage:String
    Field mediumImage:String
    Field largeImage:String
    Field price:Money
    Field comment:String
    Field customs:String
    Field downloads_BasicItem:String
    Field groups:String
    Field options:String
    Field permissions:String
    Field specials:String
    Field downloadable_BasicItem:Int
    Field timeEntered:String
    Field lastModified:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicItem()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_BasicItem:BasicItem(itemHashMap:HashMap)
        Self.jfields_BasicItem()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRODUCTSEARCHLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "Constructor(HashMap)")
        End If
        Self.itemId = String(itemHashMap.get(Self.basicItemData_t.ID))
        Self.number = String(itemHashMap.get(Self.basicItemData_t.NUMBER))
        Self.inBaskets = String(itemHashMap.get(Self.basicItemData_t.INBASKETS))
        Self.weight = String(itemHashMap.get(Self.basicItemData_t.WEIGHT))
        Self.enabled = String(itemHashMap.get(EntryData_S.getInstance().ENABLE))
        Self.newOrUsed = String(itemHashMap.get(Self.basicItemData_t.NEWORUSED))
        Self.summary = String(itemHashMap.get(Self.basicItemData_t.SUMMARY))
        Self.distributor = String(itemHashMap.get(Self.basicItemData_t.DISTRIBUTOR))
        Self.idUsedByDistributor = String(itemHashMap.get(Self.basicItemData_t.IDUSEDBYDISTRIBUTOR))
        Self.producedBy = String(itemHashMap.get(Self.basicItemData_t.PRODUCEDBY))
        Self.productionDate = String(itemHashMap.get(Self.basicItemData_t.PRODUCTIONDATE))
        Self.startProductionDate = String(itemHashMap.get(Self.basicItemData_t.STARTPRODUCTIONDATE))
        Self.description = String(itemHashMap.get(Self.basicItemData_t.DESCRIPTION))
        Self.keywords = String(itemHashMap.get(Self.basicItemData_t.KEYWORDS))
        Self.category = String(itemHashMap.get(Self.basicItemData_t.CATEGORY))
        Self.type_ = String(itemHashMap.get(Self.basicItemData_t.TYPE_))
        Self.smallImage = String(itemHashMap.get(Self.basicItemData_t.SMALLIMAGE))
        Self.mediumImage = String(itemHashMap.get(Self.basicItemData_t.MEDIUMIMAGE))
        Self.largeImage = String(itemHashMap.get(Self.basicItemData_t.LARGEIMAGE))
        Self.timeEntered = String(itemHashMap.get(EntryData_S.getInstance().TIMECREATED))
        Self.lastModified = String(itemHashMap.get(EntryData_S.getInstance().LASTMODIFIED))
        Self.price = New Money.jinit_Money(String(itemHashMap.get(Self.basicItemData_t.PRICE)))
        Self.comment = String(itemHashMap.get(Self.basicItemData_t.COMMENT))
        Self.customs = String(itemHashMap.get(Self.basicItemData_t.CUSTOMS))
        Self.setDownloads(String(itemHashMap.get(Self.basicItemData_t.DOWNLOADS)))
        Self.groups = String(itemHashMap.get(Self.basicItemData_t.GROUPS))
        Self.options = String(itemHashMap.get(Self.basicItemData_t.OPTIONS))
        Self.permissions = String(itemHashMap.get(Self.basicItemData_t.PERMISSIONS))
        Self.specials = String(itemHashMap.get(Self.basicItemData_t.SPECIALS))
        Return Self
    End Method
    

    Method jinit_BasicItem:BasicItem()
        Self.jfields_BasicItem()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRODUCTSEARCHLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Local EMPTY:String = StringUtil_S.getInstance().EMPTY_STRING
        Self.itemId = New ProductIdGenerator.jinit_ProductIdGenerator().getNext()
        Self.number = CommonPhoneStrings_S.getInstance().ZERO
        Self.inBaskets = EMPTY
        Self.weight = EMPTY
        Self.enabled = EMPTY
        Self.newOrUsed = EMPTY
        Self.summary = EMPTY
        Self.distributor = EMPTY
        Self.idUsedByDistributor = EMPTY
        Self.producedBy = EMPTY
        Self.productionDate = EMPTY
        Self.startProductionDate = EMPTY
        Self.description = EMPTY
        Self.keywords = EMPTY
        Self.category = EMPTY
        Self.type_ = EMPTY
        Self.smallImage = EMPTY
        Self.mediumImage = EMPTY
        Self.largeImage = EMPTY
        Self.timeEntered = EMPTY
        Self.lastModified = EMPTY
        Self.price = New Money.jinit_Money()
        Self.comment = EMPTY
        Self.customs = EMPTY
        Self.setDownloads(EMPTY)
        Self.groups = EMPTY
        Self.options = EMPTY
        Self.permissions = EMPTY
        Self.specials = EMPTY
        Return Self
    End Method
    

    Method setId(itemId:String)
        Self.itemId = itemId
    End Method
    

    Method setNumber(number:String)
        Self.number = number
    End Method
    

    Method setInBaskets(value:String)
        Self.inBaskets = value
    End Method
    

    Method setWeight(value:String)
        Self.weight = value
    End Method
    

    Method setNewOrUsed(value:String)
        Self.newOrUsed = value
    End Method
    

    Method setSummary(value:String)
        Self.summary = value
    End Method
    

    Method setDistributor(value:String)
        Self.distributor = value
    End Method
    

    Method setIdUsedByDistributor(value:String)
        Self.idUsedByDistributor = value
    End Method
    

    Method setProducedBy(value:String)
        Self.producedBy = value
    End Method
    

    Method setProductionDate(value:String)
        Self.productionDate = value
    End Method
    

    Method setStartProductionDate(value:String)
        Self.startProductionDate = value
    End Method
    

    Method setDescription(value:String)
        Self.description = value
    End Method
    

    Method setKeywords(value:String)
        Self.keywords = value
    End Method
    

    Method setCategory(value:String)
        Self.category = value
    End Method
    

    Method setType(value:String)
        Self.type_ = value
    End Method
    

    Method setSmallImage(value:String)
        Self.smallImage = value
    End Method
    

    Method setMediumImage(value:String)
        Self.mediumImage = value
    End Method
    

    Method setLargeImage(value:String)
        Self.largeImage = value
    End Method
    

    Method setTimeEntered(value:String)
        Self.timeEntered = value
    End Method
    

    Method setLastModified(value:String)
        Self.lastModified = value
    End Method
    

    Method setPrice(value:Money)
        Self.price = value
    End Method
    

    Method setComment(value:String)
        Self.comment = value
    End Method
    

    Method setCustoms(value:String)
        Self.customs = value
    End Method
    

    Method setDownloads(value:String)
        Self.downloads_BasicItem = value
        If (Not StringValidationUtil_S.getInstance().isEmpty(Self.downloads_BasicItem)) Then
            Local downloadInteger:JInteger = JInteger_S.valueOf(Self.downloads_BasicItem)
            If downloadInteger.intValue() <> 0 Then
                Self.setDownloadable(True)
            End If
        End If
    End Method
    

    Method setGroups(value:String)
        Self.groups = value
    End Method
    

    Method setOptions(value:String)
        Self.options = value
    End Method
    

    Method setPermissions(value:String)
        Self.permissions = value
    End Method
    

    Method setSpecials(value:String)
        Self.specials = value
    End Method
    

    Method setEnabled(value:String)
        Self.enabled = value
    End Method
    

    Method getId:String()
        Return Self.itemId
    End Method
    

    Method getNumber:String()
        Return Self.number
    End Method
    

    Method getInBaskets:String()
        Return Self.inBaskets
    End Method
    

    Method getWeight:String()
        Return Self.weight
    End Method
    

    Method getNewOrUsed:String()
        Return Self.newOrUsed
    End Method
    

    Method getSummary:String()
        Return Self.summary
    End Method
    

    Method getDistributor:String()
        Return Self.distributor
    End Method
    

    Method getIdUsedByDistributor:String()
        Return Self.idUsedByDistributor
    End Method
    

    Method getProducedBy:String()
        Return Self.producedBy
    End Method
    

    Method getProductionDate:String()
        Return Self.productionDate
    End Method
    

    Method getStartProductionDate:String()
        Return Self.startProductionDate
    End Method
    

    Method getDescription:String()
        Return Self.description
    End Method
    

    Method getKeywords:String()
        Return Self.keywords
    End Method
    

    Method getCategory:String()
        Return Self.category
    End Method
    

    Method getType:String()
        Return Self.type_
    End Method
    

    Method getSmallImage:String()
        Return Self.smallImage
    End Method
    

    Method getMediumImage:String()
        Return Self.mediumImage
    End Method
    

    Method getLargeImage:String()
        Return Self.largeImage
    End Method
    

    Method getTimeEntered:String()
        Return Self.timeEntered
    End Method
    

    Method getLastModified:String()
        Return Self.lastModified
    End Method
    

    Method getPrice:Money()
        Return Self.price
    End Method
    

    Method getComment:String()
        Return Self.comment
    End Method
    

    Method getCustoms:String()
        Return Self.customs
    End Method
    

    Method getDownloads:String()
        Return Self.downloads_BasicItem
    End Method
    

    Method getGroups:String()
        Return Self.groups
    End Method
    

    Method getOptions:String()
        Return Self.options
    End Method
    

    Method getPermissions:String()
        Return Self.permissions
    End Method
    

    Method getSpecials:String()
        Return Self.specials
    End Method
    

    Method setDownloadable(downloadable:Int)
        Self.downloadable_BasicItem = downloadable
    End Method
    

    Method isDownloadable:Int()
        Return Self.downloadable_BasicItem
    End Method
    

    Method getEnabled:String()
        Return Self.enabled
    End Method
    

    Method getTotal:Money()
        Local itemTotal:Money = New Money.jinit_Money(Self.price)
        itemTotal.multiply(New JInteger.jinit_JInteger(Self.number).intValue())
        Return itemTotal
    End Method
    

    Method toHashMap:HashMap()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRODUCTSEARCHLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "toHashMap")
        End If
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(Self.basicItemData_t.ID, Self.itemId)
        hashMap_l.put(Self.basicItemData_t.NUMBER, Self.number)
        hashMap_l.put(Self.basicItemData_t.INBASKETS, Self.inBaskets)
        hashMap_l.put(Self.basicItemData_t.WEIGHT, Self.weight)
        hashMap_l.put(EntryData_S.getInstance().ENABLE, Self.enabled)
        hashMap_l.put(Self.basicItemData_t.NEWORUSED, Self.newOrUsed)
        hashMap_l.put(Self.basicItemData_t.SUMMARY, Self.summary)
        hashMap_l.put(Self.basicItemData_t.DISTRIBUTOR, Self.distributor)
        hashMap_l.put(Self.basicItemData_t.IDUSEDBYDISTRIBUTOR, Self.idUsedByDistributor)
        hashMap_l.put(Self.basicItemData_t.PRODUCEDBY, Self.producedBy)
        hashMap_l.put(Self.basicItemData_t.PRODUCTIONDATE, Self.productionDate)
        hashMap_l.put(Self.basicItemData_t.STARTPRODUCTIONDATE, Self.startProductionDate)
        hashMap_l.put(Self.basicItemData_t.DESCRIPTION, Self.description)
        hashMap_l.put(Self.basicItemData_t.KEYWORDS, Self.keywords)
        hashMap_l.put(Self.basicItemData_t.CATEGORY, Self.category)
        hashMap_l.put(Self.basicItemData_t.TYPE_, Self.type_)
        hashMap_l.put(Self.basicItemData_t.SMALLIMAGE, Self.smallImage)
        hashMap_l.put(Self.basicItemData_t.MEDIUMIMAGE, Self.mediumImage)
        hashMap_l.put(Self.basicItemData_t.LARGEIMAGE, Self.largeImage)
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString()
        hashMap_l.put(EntryData_S.getInstance().LASTMODIFIED, time)
        hashMap_l.put(Self.basicItemData_t.PRICE, Self.price.toString())
        hashMap_l.put(Self.basicItemData_t.COMMENT, Self.comment)
        hashMap_l.put(Self.basicItemData_t.CUSTOMS, Self.customs)
        hashMap_l.put(Self.basicItemData_t.DOWNLOADS, Self.getDownloads())
        hashMap_l.put(Self.basicItemData_t.GROUPS, Self.groups)
        hashMap_l.put(Self.basicItemData_t.OPTIONS, Self.options)
        hashMap_l.put(Self.basicItemData_t.PERMISSIONS, Self.permissions)
        hashMap_l.put(Self.basicItemData_t.SPECIALS, Self.specials)
        Return hashMap_l
    End Method
    

    Method toVector:BasicArrayList()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRODUCTSEARCHLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "toVector")
        End If
        Local values:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        values.add(Self.itemId)
        values.add(Self.number)
        values.add(Self.inBaskets)
        values.add(Self.weight)
        values.add(Self.enabled)
        values.add(Self.newOrUsed)
        values.add(Self.summary)
        values.add(Self.distributor)
        values.add(Self.idUsedByDistributor)
        values.add(Self.producedBy)
        values.add(Self.productionDate)
        values.add(Self.startProductionDate)
        values.add(Self.description)
        values.add(Self.keywords)
        values.add(Self.category)
        values.add(Self.type_)
        values.add(Self.getSmallImage())
        values.add(Self.getMediumImage())
        values.add(Self.getLargeImage())
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString()
        values.add(time)
        values.add(time)
        values.add(Self.price.toString())
        values.add(Self.comment)
        values.add(Self.customs)
        values.add(Self.getDownloads())
        values.add(Self.groups)
        values.add(Self.options)
        values.add(Self.permissions)
        values.add(Self.specials)
        Return values
    End Method
    

    Method getKey:Object()
        Return Self.getId()
    End Method
End Type

Type BasicItem_S
    Global jinst:BasicItem_S

    Function jc:BasicItem_S()
        If jinst = Null Then
            jinst = New BasicItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

