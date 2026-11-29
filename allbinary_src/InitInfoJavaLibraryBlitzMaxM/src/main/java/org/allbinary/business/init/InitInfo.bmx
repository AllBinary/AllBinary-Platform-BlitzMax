' Generated Code Do Not Modify
' package org.allbinary.business.init
' juses AbPath InitInfoEntity LogConfigTypes LogConfigTypeFactory PreLogUtil Exception InitException StringUtil HashMap BooleanUtil StdUtil

Type InitInfo Extends JObject
    Field TESTING_u7:String
    Field MAINPATH_u8:String
    Field TESTHTMLPATH_u12:String
    Field testing_InitInfo_u0:String
    Field mainPath_InitInfo_u1:AbPath
    Field testHtmlPath_InitInfo_u2:AbPath
    Field hasRead_InitInfo:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InitInfo()
        Self.TESTING_u7 = "TESTING"
        Self.MAINPATH_u8 = "MAINPATH"
        Self.TESTHTMLPATH_u12 = "TESTHTMLPATH"
        Self.testing_InitInfo_u0 = Null
        Self.mainPath_InitInfo_u1 = Null
        Self.testHtmlPath_InitInfo_u2 = Null
        Self.hasRead_InitInfo = False
    End Method
    

    Method jinit_InitInfo:InitInfo()
        Self.jfields_InitInfo()
        Return Self
    End Method
    

    Method set()
        Try
            Local initInfoEntity_l:InitInfoEntity = New InitInfoEntity.jinit_InitInfoEntity()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADER) Then
                PreLogUtil_S.put("created entity", "InitInfo", "set()")
            End If
            If (Not initInfoEntity_l.is()) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADER) Then
                    PreLogUtil_S.put("adding", "InitInfo", "set()")
                End If
                initInfoEntity_l.add()
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADER) Then
                    PreLogUtil_S.put("update", "InitInfo", "set()")
                End If
                initInfoEntity_l.update()
            End If
            Self.hasRead_InitInfo = False
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                PreLogUtil_S.putOE("error", "InitInfo", "set()", e)
            End If
        End Try
    End Method
    

    Method set(hashMap_l:HashMap)
        Try
            Self.testing_InitInfo_u0 = String(hashMap_l.get(Self.TESTING_u7))
            Self.mainPath_InitInfo_u1 = New AbPath.jinit_AbPath(String(hashMap_l.get(Self.MAINPATH_u8)), StringUtil_S.getInstance().EMPTY_STRING)
            Self.testHtmlPath_InitInfo_u2 = New AbPath.jinit_AbPath(String(hashMap_l.get(Self.TESTHTMLPATH_u12)), StringUtil_S.getInstance().EMPTY_STRING)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                PreLogUtil_S.putOE("error", "InitInfo", "set()", e)
            End If
        End Try
    End Method
    

    Method get()
        Try
            Self.testing_InitInfo_u0 = Null
            Self.mainPath_InitInfo_u1 = Null
            Self.testHtmlPath_InitInfo_u2 = Null
            Local initInfoEntity_l:InitInfoEntity = New InitInfoEntity.jinit_InitInfoEntity()
            initInfoEntity_l.get()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                PreLogUtil_S.putOE("error", "InitInfo", "set()", e)
            End If
            Return
        End Try
    End Method
    

    Method setHasRead(value:Int)
        Self.hasRead_InitInfo = value
    End Method
    

    Method updateIfNeeded()
        Try
            If (Not Self.hasRead_InitInfo) Then
                Self.hasRead_InitInfo = True
                Self.get()
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                PreLogUtil_S.putOE("error", "InitInfo", "updateIfNeeded()", e)
            End If
            Return
        End Try
    End Method
    

    Method isTesting:Int()
        Try
            Self.updateIfNeeded()
            Return BooleanUtil_S.getInstance().getFromString(Self.testing_InitInfo_u0)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                PreLogUtil_S.putOE("error", "InitInfo", "updateIfNeeded()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method getTesting:String()
        Self.updateIfNeeded()
        Return Self.testing_InitInfo_u0
    End Method
    

    Method getTestHtmlPath:String()
        Self.updateIfNeeded()
        If Self.testHtmlPath_InitInfo_u2 <> Null Then
            Return Self.testHtmlPath_InitInfo_u2.toString()
        Else
            Return ""
        End If
        Return ""
    End Method
    

    Method getMainPath:String()
        Self.updateIfNeeded()
        If Self.mainPath_InitInfo_u1 <> Null Then
            Return Self.mainPath_InitInfo_u1.toString()
        Else
            Return ""
        End If
        Return ""
    End Method
    

    Method setTesting(value:String)
        Self.testing_InitInfo_u0 = value
    End Method
    

    Method setTestHtmlPath(value:AbPath)
        Self.testHtmlPath_InitInfo_u2 = value
    End Method
    

    Method setMainPath(value:AbPath)
        Self.mainPath_InitInfo_u1 = value
    End Method
    

    Method isMainPathValid:Int(abPath_l:AbPath)
        Return True
    End Method
    

    Method isTestHtmlPathValid:Int(abPath_l:AbPath)
        Return True
    End Method
    

    Method isTestingValid:Int(testing:String)
        Return BooleanUtil_S.getInstance().isStringBoolean(testing)
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(Self.TESTING_u7, Self.getTesting())
        hashMap_l.put(Self.MAINPATH_u8, Self.getMainPath())
        hashMap_l.put(Self.TESTHTMLPATH_u12, Self.getTestHtmlPath())
        Return hashMap_l
    End Method
End Type

Type InitInfo_S
    Global jinst:InitInfo_S
    Field instance:InitInfo

    Function jc:InitInfo_S()
        If jinst = Null Then
            jinst = New InitInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InitInfo.jinit_InitInfo()
    End Method
    

    Function getInstance:InitInfo()
        Return InitInfo_S.jc().instance
    End Function
End Type

