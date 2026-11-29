' Generated Code Do Not Modify
' package org.allbinary.business.init
' juses LogUtil PATH_GLOBALS StringUtil AbPath URLGLOBALS AbFile DataOutputStreamFactory AbDataOutputStream WeakCrypt DatabaseEncoder LogConfigTypes LogConfigTypeFactory Exception AbFileLocalInputStream AbDataInputStream

Type InstallerInfo Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InstallerInfo()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InstallerInfo:InstallerInfo()
        Self.jfields_InstallerInfo()
        Return Self
    End Method
    

    Method write()
        Local FILEABPATH_l:AbPath = New AbPath.jinit_AbPath(URLGLOBALS_S.getMainPath() + InstallerInfo_S.jc().PACKAGE, InstallerInfo_S.jc().INITFILENAME)
        Try
            Local newFile:AbFile = AbFile_S.createAbFileFromAbPath(FILEABPATH_l)
            newFile.createNewFile()
            Local dataOutputStream:AbDataOutputStream = DataOutputStreamFactory_S.getInstance().getInstanceForAbFile(newFile)
            Local cryptedUserName:Int[] = JR.string_getBytes(New WeakCrypt.jinit_WeakCrypt(1).encrypt(Self.getUserName()))
            Local cryptedPassword:Int[] = JR.string_getBytes(New WeakCrypt.jinit_WeakCrypt(2).encrypt(Self.getPassword()))
            dataOutputStream.writeUTF(DatabaseEncoder_S.encode(cryptedUserName))
            dataOutputStream.writeUTF(DatabaseEncoder_S.encode(cryptedPassword))
            InstallerInfo_S.jc().hasRead = False
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                Self.logUtil_t.putF("Failed", Self, "write")
            End If
            Throw e
        End Try
    End Method
    

    Method read()
        Local FILEABPATH_l:AbPath = New AbPath.jinit_AbPath(URLGLOBALS_S.getMainPath() + InstallerInfo_S.jc().PACKAGE, InstallerInfo_S.jc().INITFILENAME)
        Try
            Local file:AbFile = AbFile_S.createAbFileFromAbPath(FILEABPATH_l)
            If file.isFile() Then
                Local iFile:AbFileLocalInputStream = New AbFileLocalInputStream.jinit_AbFileLocalInputStream(file)
                Local iData:AbDataInputStream = New AbDataInputStream.jinit_AbDataInputStream(iFile)
                Local decryptedUserName:String = JR.newString(DatabaseEncoder_S.decode(iData.readUTF()))
                Local decryptedPassword:String = JR.newString(DatabaseEncoder_S.decode(iData.readUTF()))
                Self.setUserName(New WeakCrypt.jinit_WeakCrypt(1).decrypt(decryptedUserName))
                Self.setPassword(New WeakCrypt.jinit_WeakCrypt(2).decrypt(decryptedPassword))
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADER) Then
                    Self.logUtil_t.putF("Not a File - Failed Loading: " + FILEABPATH_l.toString(), Self, "read")
                End If
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                Self.logUtil_t.putF("Failed", Self, "read")
            End If
        End Try
    End Method
    

    Method setUserName(userName:String)
        InstallerInfo_S.jc().userName = userName
    End Method
    

    Method setPassword(password:String)
        InstallerInfo_S.jc().password = password
    End Method
    

    Method updateIfNeeded()
        If (Not InstallerInfo_S.jc().hasRead) Then
            InstallerInfo_S.jc().hasRead = True
            Self.read()
            If (InstallerInfo_S.jc().userName = Null) Or (InstallerInfo_S.jc().password = Null) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADER) Then
                    Self.logUtil_t.putF("Failed", Self, "updateIfNeeded")
                End If
            End If
        End If
    End Method
    

    Method getUserName:String()
        Self.updateIfNeeded()
        Return InstallerInfo_S.jc().userName
    End Method
    

    Method getPassword:String()
        Self.updateIfNeeded()
        Return InstallerInfo_S.jc().password
    End Method
    

    Method isValid:Int(userName:String, password:String)
        Self.updateIfNeeded()
        If (((InstallerInfo_S.jc().userName <> Null) And ((InstallerInfo_S.jc().userName).Compare(userName) = 0)) And (InstallerInfo_S.jc().password <> Null)) And ((InstallerInfo_S.jc().password).Compare(password) = 0) Then
            Return True
        End If
        Return False
    End Method
End Type

Type InstallerInfo_S
    Global jinst:InstallerInfo_S
    Field instance:InstallerInfo
    Field INITFILENAME:String
    Field PACKAGE:String
    Field userName:String
    Field password:String
    Field hasRead:Int

    Function jc:InstallerInfo_S()
        If jinst = Null Then
            jinst = New InstallerInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InstallerInfo.jinit_InstallerInfo()
        Self.INITFILENAME = "installerdata.dat"
        Self.PACKAGE = PATH_GLOBALS_S.getInstance().INIT_PATH
        Self.userName = StringUtil_S.getInstance().EMPTY_STRING
        Self.password = StringUtil_S.getInstance().EMPTY_STRING
        Self.hasRead = False
    End Method
    

    Function setHasRead(value:Int)
        InstallerInfo_S.jc().hasRead = value
    End Function
End Type

