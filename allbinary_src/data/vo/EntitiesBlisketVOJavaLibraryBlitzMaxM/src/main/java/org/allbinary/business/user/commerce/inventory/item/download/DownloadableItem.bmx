' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item.download
' juses JLong StringUtil ProductIdGenerator EntryData Exception DownloadItemData BasicItemData StringValidationUtil TimeUtil HashMap Calendar BasicArrayListD BasicArrayList StdUtil

Type DownloadableItem Extends JObject
    Field id_DownloadableItem:String
    Field basicItemId_DownloadableItem:String
    Field enabled_DownloadableItem:String
    Field system_DownloadableItem:String
    Field platform_DownloadableItem:String
    Field specialName_DownloadableItem:String
    Field version_DownloadableItem:String
    Field changes_DownloadableItem:String
    Field licenseFile_DownloadableItem:String
    Field file_DownloadableItem:String
    Field size_DownloadableItem:JLong
    Field validTime_DownloadableItem:JLong
    Field retries_DownloadableItem:String
    

    Method jinit_DownloadableItem:DownloadableItem(id:String)
        Local EMPTY_STRING:String = StringUtil_S.getInstance().EMPTY_STRING
        Self.id_DownloadableItem = New ProductIdGenerator.jinit_ProductIdGenerator().getNext()
        Self.basicItemId_DownloadableItem = id
        Self.enabled_DownloadableItem = EntryData_S.getInstance().YES
        Self.system_DownloadableItem = "Java"
        Self.platform_DownloadableItem = "Android"
        Self.specialName_DownloadableItem = EMPTY_STRING
        Self.version_DownloadableItem = EMPTY_STRING
        Self.changes_DownloadableItem = EMPTY_STRING
        Self.licenseFile_DownloadableItem = EMPTY_STRING
        Self.file_DownloadableItem = EMPTY_STRING
        Self.size_DownloadableItem = JLong_S.valueOf(0)
        Self.validTime_DownloadableItem = JLong_S.valueOf(0)
        Self.retries_DownloadableItem = EMPTY_STRING
        Return Self
    End Method
    

    Method jinit_DownloadableItem:DownloadableItem(hashMap_l:HashMap)
        Self.id_DownloadableItem = String(hashMap_l.get(DownloadItemData_S.jc().ID))
        Self.basicItemId_DownloadableItem = String(hashMap_l.get(BasicItemData_S.getInstance().ID))
        Self.enabled_DownloadableItem = String(hashMap_l.get(EntryData_S.getInstance().ENABLE))
        Self.system_DownloadableItem = String(hashMap_l.get(DownloadItemData_S.jc().SYSTEM))
        Self.platform_DownloadableItem = String(hashMap_l.get(DownloadItemData_S.jc().PLATFORM))
        Self.specialName_DownloadableItem = String(hashMap_l.get(DownloadItemData_S.jc().SPECIAL_NAME))
        Self.version_DownloadableItem = String(hashMap_l.get(DownloadItemData_S.jc().VERSION))
        Self.changes_DownloadableItem = String(hashMap_l.get(DownloadItemData_S.jc().CHANGES))
        Self.licenseFile_DownloadableItem = String(hashMap_l.get(DownloadItemData_S.jc().LICENSE_FILE))
        Self.file_DownloadableItem = String(hashMap_l.get(DownloadItemData_S.jc().FILE))
        Local value:String = String(hashMap_l.get(DownloadItemData_S.jc().SIZE))
        If (Not StringValidationUtil_S.getInstance().isEmpty(value)) Then
            Self.size_DownloadableItem = JLong_S.valueOf(value)
        Else
            Self.size_DownloadableItem = New JLong.jinit_JLong(0)
        End If
        Local validTime:String = String(hashMap_l.get(DownloadItemData_S.jc().VALID_TIME))
        If (Not StringValidationUtil_S.getInstance().isEmpty(validTime)) Then
            Self.validTime_DownloadableItem = JLong_S.valueOf(validTime)
        Else
            Local totalYears:String = String(hashMap_l.get(DownloadItemData_S.jc().VALID_TIME_YEARS))
            Local totalMonths:String = String(hashMap_l.get(DownloadItemData_S.jc().VALID_TIME_MONTHS))
            Local totalDays:String = String(hashMap_l.get(DownloadItemData_S.jc().VALID_TIME_DAYS))
            Local totalHours:String = String(hashMap_l.get(DownloadItemData_S.jc().VALID_TIME_HOURS))
            Local totalMinutes:String = String(hashMap_l.get(DownloadItemData_S.jc().VALID_TIME_MINUTES))
            Local totalSeconds:String = String(hashMap_l.get(DownloadItemData_S.jc().VALID_TIME_SECONDS))
            Local totalTime:Long = TimeUtil_S.getInstance().getTotalTime(totalYears, totalMonths, totalDays, totalHours, totalMinutes, totalSeconds)
            Self.validTime_DownloadableItem = New JLong.jinit_JLong(totalTime)
        End If
        Self.retries_DownloadableItem = String(hashMap_l.get(DownloadItemData_S.jc().RETRIES))
        Return Self
    End Method
    

    Method toVector:BasicArrayList()
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString()
        Local values:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        values.add(Self.getId())
        values.add(Self.basicItemId_DownloadableItem)
        values.add(Self.enabled_DownloadableItem)
        values.add(Self.getSpecialName())
        values.add(Self.getVersion())
        values.add(Self.getChanges())
        values.add(Self.getSystem())
        values.add(Self.getPlatform())
        values.add(Self.getLicenseFile())
        values.add(Self.getFile())
        values.add(Self.getSize().toString())
        values.add(Self.getValidTime().toString())
        values.add(Self.getRetries())
        values.add(time)
        values.add(time)
        Return values
    End Method
    

    Method toHashMap:HashMap()
        Local values:HashMap = StdUtil_S.getInstance().createHashMap()
        values.put(DownloadItemData_S.jc().ID, Self.getId())
        values.put(BasicItemData_S.getInstance().ID, Self.basicItemId_DownloadableItem)
        values.put(EntryData_S.getInstance().ENABLE, Self.enabled_DownloadableItem)
        values.put(DownloadItemData_S.jc().SYSTEM, Self.getSystem())
        values.put(DownloadItemData_S.jc().PLATFORM, Self.getPlatform())
        values.put(DownloadItemData_S.jc().SPECIAL_NAME, Self.getSpecialName())
        values.put(DownloadItemData_S.jc().VERSION, Self.getVersion())
        values.put(DownloadItemData_S.jc().CHANGES, Self.getChanges())
        values.put(DownloadItemData_S.jc().LICENSE_FILE, Self.getLicenseFile())
        values.put(DownloadItemData_S.jc().FILE, Self.getFile())
        values.put(DownloadItemData_S.jc().SIZE, Self.getSize().toString())
        values.put(DownloadItemData_S.jc().VALID_TIME, Self.getValidTime().toString())
        values.put(DownloadItemData_S.jc().RETRIES, Self.getRetries())
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
        values.put(EntryData_S.getInstance().LASTMODIFIED, time)
        Return values
    End Method
    

    Method getId:String()
        Return Self.id_DownloadableItem
    End Method
    

    Method getSystem:String()
        Return Self.system_DownloadableItem
    End Method
    

    Method getPlatform:String()
        Return Self.platform_DownloadableItem
    End Method
    

    Method getSpecialName:String()
        Return Self.specialName_DownloadableItem
    End Method
    

    Method getVersion:String()
        Return Self.version_DownloadableItem
    End Method
    

    Method getChanges:String()
        Return Self.changes_DownloadableItem
    End Method
    

    Method getLicenseFile:String()
        Return Self.licenseFile_DownloadableItem
    End Method
    

    Method getFile:String()
        Return Self.file_DownloadableItem
    End Method
    

    Method getSize:JLong()
        Return Self.size_DownloadableItem
    End Method
    

    Method getValidTime:JLong()
        Return Self.validTime_DownloadableItem
    End Method
    

    Method getRetries:String()
        Return Self.retries_DownloadableItem
    End Method
End Type

Type DownloadableItem_S
    Global jinst:DownloadableItem_S

    Function jc:DownloadableItem_S()
        If jinst = Null Then
            jinst = New DownloadableItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

