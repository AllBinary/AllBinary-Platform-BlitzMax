' Generated Code Do Not Modify
' package org.allbinary.business.backup
' juses LogUtil StringUtil CommonStrings Directory AbPath AbFile BasicArrayList Exception StringMaker URLGLOBALS PATH_GLOBALS BasicArrayListD StoreFrontsEntityFactory StoreFrontsEntity PreLogUtil StoreFrontInterface ZipFileUtil

Type BlisketBackupFactory Extends JObject
    Field logUtil_t:LogUtil
    Field stringUtil_BlisketBackupFactory_t:StringUtil
    Field commonStrings_BlisketBackupFactory_t:CommonStrings
    Field directory_BlisketBackupFactory_t:Directory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BlisketBackupFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.stringUtil_BlisketBackupFactory_t = StringUtil_S.getInstance()
        Self.commonStrings_BlisketBackupFactory_t = CommonStrings_S.getInstance()
        Self.directory_BlisketBackupFactory_t = Directory_S.getInstance()
    End Method

    Method jinit_BlisketBackupFactory:BlisketBackupFactory()
        Self.jfields_BlisketBackupFactory()
        Return Self
    End Method
    

    Method getFileBasicArrayList:BasicArrayList(pathString:String)
        Local path:AbPath = New AbPath.jinit_AbPath(pathString, Self.stringUtil_BlisketBackupFactory_t.EMPTY_STRING)
        Local file:AbFile = AbFile_S.createAbFileFromAbPath(path)
        Return Self.directory_BlisketBackupFactory_t.search(file, True)
    End Method
    

    Method backup()
        Try
            Self.logUtil_t.putF(Self.commonStrings_BlisketBackupFactory_t.START, Self, "backup()")
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(URLGLOBALS_S.getWebappPath())
            stringBuffer.append(PATH_GLOBALS_S.getInstance().BACKUP_PATH)
            Local backupPath:String = stringBuffer.toString()
            Local path:AbPath = New AbPath.jinit_AbPath(backupPath, Self.stringUtil_BlisketBackupFactory_t.EMPTY_STRING)
            Local fileBasicArrayList:BasicArrayList = Self.getFileBasicArrayList(backupPath)
            Self.backup(fileBasicArrayList, path.toFileSystemString() + "backup.zip")
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_BlisketBackupFactory_t.EXCEPTION, Self, "backup()", e)
        End Try
    End Method
    

    Method backupViews()
        Try
            Self.logUtil_t.putF(Self.commonStrings_BlisketBackupFactory_t.START, Self, "backupViews()")
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(URLGLOBALS_S.getWebappPath())
            stringBuffer.append(PATH_GLOBALS_S.getInstance().BACKUP_PATH)
            Local backupPath:String = stringBuffer.toString()
            Local path:AbPath = New AbPath.jinit_AbPath(backupPath, Self.stringUtil_BlisketBackupFactory_t.EMPTY_STRING)
            Local fileBasicArrayList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local storeFrontsEntity_l:StoreFrontsEntity = StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance()
            Local storeFrontNamesBasicArrayList:BasicArrayList = storeFrontsEntity_l.getStoreFrontNames()
            Local size:Int = storeFrontNamesBasicArrayList.size()
            Local nextStore:String = ""
            Local viewsPath:String = ""
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                nextStore = String(storeFrontNamesBasicArrayList.get(index))
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(URLGLOBALS_S.getWebappPath())
                stringBuffer.append(PATH_GLOBALS_S.getInstance().VIEWS_PATH)
                stringBuffer.append(nextStore)
                viewsPath = stringBuffer.toString()
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append("Backup Store Views: ")
                stringBuffer.append(nextStore)
                stringBuffer.append(" from: ")
                stringBuffer.append(viewsPath)
                PreLogUtil_S.put(stringBuffer.toString(), Self, "backupViews()")
                fileBasicArrayList.addAllList(Self.getFileBasicArrayList(viewsPath))
                    index :+ 1
                Wend
            End If
            Self.backup(fileBasicArrayList, path.toFileSystemString() + "backupViews.zip")
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_BlisketBackupFactory_t.EXCEPTION, Self, "backupViews()", e)
        End Try
    End Method
    

    Method backupResources()
        Try
            Self.logUtil_t.putF(Self.commonStrings_BlisketBackupFactory_t.START, Self, "backupResources()")
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(URLGLOBALS_S.getWebappPath())
            stringBuffer.append(PATH_GLOBALS_S.getInstance().BACKUP_PATH)
            Local backupPath:String = stringBuffer.toString()
            Local path:AbPath = New AbPath.jinit_AbPath(backupPath, Self.stringUtil_BlisketBackupFactory_t.EMPTY_STRING)
            Local fileBasicArrayList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local storeFrontsEntity_l:StoreFrontsEntity = StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance()
            Local storeFrontNamesBasicArrayList:BasicArrayList = storeFrontsEntity_l.getStoreFrontNames()
            Local size:Int = storeFrontNamesBasicArrayList.size()
            Local nextStore:String = ""
            Local storeFrontInterface_l:StoreFrontInterface
            Local resourcesPath:String = ""
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < size
                nextStore = String(storeFrontNamesBasicArrayList.get(index))
                storeFrontInterface_l = storeFrontsEntity_l.getStoreFrontInterface(nextStore)
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(URLGLOBALS_S.getWebappPath())
                stringBuffer.append(storeFrontInterface_l.getCurrentHostNamePath())
                stringBuffer.append(storeFrontInterface_l.getCategoryPath())
                resourcesPath = stringBuffer.toString()
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append("Backup Store Resrouces: ")
                stringBuffer.append(nextStore)
                stringBuffer.append(" from: ")
                stringBuffer.append(resourcesPath)
                PreLogUtil_S.put(stringBuffer.toString(), Self, "backupResources()")
                fileBasicArrayList.addAllList(Self.getFileBasicArrayList(resourcesPath))
                    index :+ 1
                Wend
            End If
            Self.backup(fileBasicArrayList, path.toFileSystemString() + "backupResources.zip")
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_BlisketBackupFactory_t.EXCEPTION, Self, "backupResources()", e)
        End Try
    End Method
    

    Method backupJsps()
        Try
            Self.logUtil_t.putF(Self.commonStrings_BlisketBackupFactory_t.START, Self, "backupJsps()")
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(URLGLOBALS_S.getWebappPath())
            stringBuffer.append(PATH_GLOBALS_S.getInstance().BACKUP_PATH)
            Local backupPath:String = stringBuffer.toString()
            Local path:AbPath = New AbPath.jinit_AbPath(backupPath, Self.stringUtil_BlisketBackupFactory_t.EMPTY_STRING)
            Local fileBasicArrayList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local storeFrontsEntity_l:StoreFrontsEntity = StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance()
            Local storeFrontNamesBasicArrayList:BasicArrayList = storeFrontsEntity_l.getStoreFrontNames()
            Local size:Int = storeFrontNamesBasicArrayList.size()
            Local nextStore:String = ""
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < size
                nextStore = String(storeFrontNamesBasicArrayList.get(index))
                PreLogUtil_S.put("Backup Store Jsps: " + nextStore, Self, "backupJsps()")
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(URLGLOBALS_S.getWebappPath())
                stringBuffer.append(nextStore)
                fileBasicArrayList.addAllList(Self.getFileBasicArrayList(stringBuffer.toString()))
                    index :+ 1
                Wend
            End If
            Self.backup(fileBasicArrayList, path.toFileSystemString() + "backupJsps.zip")
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_BlisketBackupFactory_t.EXCEPTION, Self, "backupJsps()", e)
        End Try
    End Method
    

    Method backup(fileBasicArrayList:BasicArrayList, zipFile:String)
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append("ZipFile: ")
            stringBuffer.append(zipFile)
            stringBuffer.append(" BasicArrayList: ")
            stringBuffer.appendint(fileBasicArrayList.size())
            PreLogUtil_S.put("Creating Backup Zip File: " + stringBuffer.toString(), Self, "backup()")
            ZipFileUtil_S.getInstance().create(zipFile, fileBasicArrayList)
            Self.logUtil_t.putF("Created Backup Zip File", Self, "backup()")
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_BlisketBackupFactory_t.EXCEPTION, Self, "backup()", e)
        End Try
    End Method
End Type

Type BlisketBackupFactory_S
    Global jinst:BlisketBackupFactory_S
    Field instance:BlisketBackupFactory

    Function jc:BlisketBackupFactory_S()
        If jinst = Null Then
            jinst = New BlisketBackupFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BlisketBackupFactory.jinit_BlisketBackupFactory()
    End Method
    

    Function getInstance:BlisketBackupFactory()
        Return BlisketBackupFactory_S.jc().instance
    End Function
End Type

