' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item.download
' juses DomNodeInterface LogUtil CommonStrings DownloadableItem LogConfigTypes LogConfigTypeFactory HashMap Calendar DownloadItemData JInteger Set Node StringUtil ModDomHelper Document Exception

Type DownloadableItemView Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field downloadableItem_DownloadableItemView_t:DownloadableItem

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DownloadableItemView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_DownloadableItemView:DownloadableItemView(downloadableItem_l:DownloadableItem)
        Self.jfields_DownloadableItemView()
        Self.downloadableItem_DownloadableItemView_t = downloadableItem_l
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRODUCTSEARCHLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "toXmlNode")
        End If
        Local hashMap_l:HashMap = Self.downloadableItem_DownloadableItemView_t.toHashMap()
        Local totalTime:Long = Self.downloadableItem_DownloadableItemView_t.getValidTime().longValue()
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local year:Int = calendar_l.get(Calendar_S.jc().YEAR)
        Local month:Int = calendar_l.get(Calendar_S.jc().MONTH)
        Local day:Int = calendar_l.get(Calendar_S.jc().DAY_OF_MONTH)
        Local hour:Int = calendar_l.get(Calendar_S.jc().HOUR)
        Local minute:Int = calendar_l.get(Calendar_S.jc().MINUTE)
        Local second:Int = calendar_l.get(Calendar_S.jc().SECOND)
        calendar_l.setTimeInMillis(calendar_l.getTimeInMillis() + totalTime)
        Local yearDelta:Int = calendar_l.get(Calendar_S.jc().YEAR)
        Local monthDelta:Int = calendar_l.get(Calendar_S.jc().MONTH)
        Local dayDelta:Int = calendar_l.get(Calendar_S.jc().DAY_OF_MONTH)
        Local hourDelta:Int = calendar_l.get(Calendar_S.jc().HOUR)
        Local minuteDelta:Int = calendar_l.get(Calendar_S.jc().MINUTE)
        Local secondDelta:Int = calendar_l.get(Calendar_S.jc().SECOND)
        hashMap_l.put(DownloadItemData_S.jc().VALID_TIME_YEARS, JInteger_S.valueOf(yearDelta - year))
        hashMap_l.put(DownloadItemData_S.jc().VALID_TIME_MONTHS, JInteger_S.valueOf(monthDelta - month))
        hashMap_l.put(DownloadItemData_S.jc().VALID_TIME_DAYS, JInteger_S.valueOf(dayDelta - day))
        hashMap_l.put(DownloadItemData_S.jc().VALID_TIME_HOURS, JInteger_S.valueOf(hourDelta - hour))
        hashMap_l.put(DownloadItemData_S.jc().VALID_TIME_MINUTES, JInteger_S.valueOf(minuteDelta - minute))
        hashMap_l.put(DownloadItemData_S.jc().VALID_TIME_SECONDS, JInteger_S.valueOf(secondDelta - second))
        Local keySet:Set = hashMap_l.keySet()
        Local node_l:Node = document_l.createElement(DownloadItemData_S.jc().NAME)
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local nameArray:Object[] = keySet.toArray()
        Local size:Int = nameArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local name:String = String(nameArray[index])
            Local value:String = String(hashMap_l.get(name))
            value = stringUtil_l.getNonNull(value)
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, name, value))
                index :+ 1
            Wend
        End If
        Return node_l
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method view:String()
        Return ""
    End Method
End Type

Type DownloadableItemView_S
    Global jinst:DownloadableItemView_S

    Function jc:DownloadableItemView_S()
        If jinst = Null Then
            jinst = New DownloadableItemView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

