' Generated Code Do Not Modify
' package org.allbinary.business.installer
' juses LogUtil AbIOSystem StringMaker URLGLOBALS PATH_GLOBALS AbPath StringUtil AbFile Directory BasicArrayList FileUtil Exception

Type InitializeCloud Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InitializeCloud()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InitializeCloud:InitializeCloud()
        Self.jfields_InitializeCloud()
        Return Self
    End Method
    

    Method initialize:Int(cloud:String, overwriteNewer:Int, overwriteAll:Int, current:Int, total:Int)
        Try
            If AbIOSystem_S.getInstance().isType("com.vobject.appengine.java.io") Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append(URLGLOBALS_S.getWebappPath())
                stringBuffer.append(cloud)
                stringBuffer.append(PATH_GLOBALS_S.getInstance().DATA_PATH)
                Local path:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(URLGLOBALS_S.getWebappPath())
                Local realPath:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
                Local file:AbFile = AbFile_S.createAbFileFromAbPath(path)
                Local fileBasicArrayList:BasicArrayList = Directory_S.getInstance().search(file, True)
                Local size:Int = fileBasicArrayList.size()
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append("Searched: ")
                stringBuffer.append(path.toFileSystemString())
                stringBuffer.append(" BasicArrayList: ")
                stringBuffer.appendint(size)
                Local portion:Int = (size / total) + 1
                Local start:Int = portion * current
                Local end_:Int = start + portion
                If end_ > size Then
                    end_ = size
                End If
                stringBuffer.append(" Section: ")
                stringBuffer.appendint(start)
                stringBuffer.append(" - ")
                stringBuffer.appendint(end_)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "initialize()")
                Local nextFile:AbFile
                If 1 Then
                    Local index:Int = start
                    #jl1
                    While index < end_
                    nextFile = AbFile(fileBasicArrayList.get(index))
                    If nextFile.isDirectory() Then
                    Else
                        FileUtil_S.getInstance().copyToCloud(nextFile, path, realPath, cloud, overwriteNewer, overwriteAll)
                    End If
                        index :+ 1
                    Wend
                End If
                Self.logUtil_t.putF("Copied Files To Cloud", Self, "initialize()")
            End If
            Return True
        Catch e:Exception
            Self.logUtil_t.put("Unable to copy installer files into cloud", Self, "initialize()", e)
            Return False
        End Try
        Return False
    End Method
End Type

Type InitializeCloud_S
    Global jinst:InitializeCloud_S
    Field CLOUD:String
    Field CLOUD_UPDATE:String

    Function jc:InitializeCloud_S()
        If jinst = Null Then
            jinst = New InitializeCloud_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLOUD = "cloud/"
        Self.CLOUD_UPDATE = "cloudupdate/"
    End Method
End Type

