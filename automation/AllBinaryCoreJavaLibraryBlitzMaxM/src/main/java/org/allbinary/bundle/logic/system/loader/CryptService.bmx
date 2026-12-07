' Generated Code Do Not Modify
' package org.allbinary.bundle.logic.system.loader
' juses LogUtil CommonStrings AbCryptUtil Globals URLGLOBALS AbKeys ByteArrayInputStream LicensingException Exception InputStream AbeClientInformationInterface BasicTextJDialog AbeLicenseInterfaceFactory AbeLicenseInterface AbeNoLicense ExitCloseListener

Type CryptService Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_CryptService_t:CommonStrings
    Field abCryptUtil_CryptService_t:AbCryptUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CryptService()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_CryptService_t = CommonStrings_S.getInstance()
        Self.abCryptUtil_CryptService_t = AbCryptUtil_S.getInstance()
    End Method
    

    Method jinit_CryptService:CryptService()
        Self.jfields_CryptService()
        Globals_S.getInstance().init(ClassLoader_S.getSystemClassLoader(), "./")
        Self.logUtil_t.putF("Set Globals: " + URLGLOBALS_S.getWebappPath(), Self, Self.commonStrings_CryptService_t.CONSTRUCTOR)
        Return Self
    End Method
    

    Method getDecryptedInputStream:InputStream(abeClientInformation:AbeClientInformationInterface, name:String, inputStream_l:InputStream)
        Try
            Local key:String = AbKeys_S.getInstance().getKey(abeClientInformation, name)
            Local decrypted:Int[] = Self.abCryptUtil_CryptService_t.decrypt(inputStream_l, key)
            Return New ByteArrayInputStream.jinit_ByteArrayInputStream(decrypted)
        Catch e:LicensingException
            Self.showLicenseDialog(abeClientInformation, e)
        Catch e:Exception
            Self.showLicenseDialog(abeClientInformation, e)
        End Try
        Return Null
    End Method
    

    Method showLicenseDialog(abeClientInformation:AbeClientInformationInterface, e:Exception)
        Try
            Self.logUtil_t.put(Self.commonStrings_CryptService_t.EXCEPTION, Self, Self.commonStrings_CryptService_t.INIT, e)
            Local basicTextJDialog_l:BasicTextJDialog = New BasicTextJDialog.jinit_BasicTextJDialog(e.getMessage())
            Try
                Local abeLicenseInterface_l:AbeLicenseInterface = AbeLicenseInterfaceFactory_S.getInstance().getLicenseInstance(abeClientInformation)
                If abeLicenseInterface_l <> AbeNoLicense_S.getInstance() Then
                    If abeLicenseInterface_l.isValid() Then
                        basicTextJDialog_l.setText("Subscription Invalid")
                    End If
                End If
            Catch e2:LicensingException
                Self.logUtil_t.put(Self.commonStrings_CryptService_t.EXCEPTION, Self, Self.commonStrings_CryptService_t.INIT, e2)
            End Try
            basicTextJDialog_l.addCloseListener(New ExitCloseListener.jinit_ExitCloseListener())
            basicTextJDialog_l.setVisible(True)
        Catch e3:Exception
            Self.logUtil_t.put(Self.commonStrings_CryptService_t.EXCEPTION, Self, Self.commonStrings_CryptService_t.INIT, e3)
        End Try
    End Method
End Type

Type CryptService_S
    Global jinst:CryptService_S

    Function jc:CryptService_S()
        If jinst = Null Then
            jinst = New CryptService_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

