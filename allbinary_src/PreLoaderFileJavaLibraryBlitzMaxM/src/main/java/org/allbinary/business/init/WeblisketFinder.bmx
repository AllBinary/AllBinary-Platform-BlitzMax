' Generated Code Do Not Modify
' package org.allbinary.business.init
' juses LogUtil CommonStrings SubDirectory AbFile LogConfigTypes LogConfigTypeFactory Exception BasicArrayList StringUtil JSystem

Type WeblisketFinder Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_WeblisketFinder_t:CommonStrings
    Field subDirectory_WeblisketFinder_t:SubDirectory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WeblisketFinder()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_WeblisketFinder_t = CommonStrings_S.getInstance()
        Self.subDirectory_WeblisketFinder_t = SubDirectory_S.getInstance()
    End Method
    

    Method jinit_WeblisketFinder:WeblisketFinder()
        Self.jfields_WeblisketFinder()
        Return Self
    End Method
    

    Method findAll:BasicArrayList(path:String)
        Try
            Self.logUtil_t.putF(Self.commonStrings_WeblisketFinder_t.START, Self, "findAll")
            Return Self.subDirectory_WeblisketFinder_t.search(WeblisketFinder_S.jc().KEY, AbFile_S.createAbFile(path))
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_WeblisketFinder_t.EXCEPTION, Self, "findAll", e)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_WeblisketFinder_t.EXCEPTION, Self, "findAll", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getInstallationPath:String(file:AbFile)
        Try
            Local filePath:String = file.getPath()
            Local end_:Int = JR.indexOf(filePath, WeblisketFinder_S.jc().KEY)
            If end_ < 0 Then
                Return ""
            End If
            Return (filePath)[0..end_]
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_WeblisketFinder_t.EXCEPTION, Self, "getInstallationPath", e)
            End If
            Return ""
        End Try
        Return ""
    End Method
End Type

Type WeblisketFinder_S
    Global jinst:WeblisketFinder_S
    Field instance:WeblisketFinder
    Field KEY:String

    Function jc:WeblisketFinder_S()
        If jinst = Null Then
            jinst = New WeblisketFinder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New WeblisketFinder.jinit_WeblisketFinder()
        Self.KEY = "installerdata.dat"
    End Method
    

    Function getInstance:WeblisketFinder()
        Return WeblisketFinder_S.jc().instance
    End Function
    

    Function main(args:String[])
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local vector:BasicArrayList = WeblisketFinder_S.getInstance().findAll(stringUtil_l.EMPTY_STRING)
        JR.out_println(String(vector.size()))
    End Function
End Type

