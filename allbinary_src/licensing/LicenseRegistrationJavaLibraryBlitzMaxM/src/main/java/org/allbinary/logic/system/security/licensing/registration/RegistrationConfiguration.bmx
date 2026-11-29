' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing.registration
' juses LogUtil FileFactory CommonStrings Exception FileStreamFactory StringUtil InputStream DataInputStream PreLogUtil StringMaker AbDataOutputStream StreamUtil OutputStream

Type RegistrationConfiguration Extends JObject
    Field logUtil_t:LogUtil
    Field registrationCode_RegistrationConfiguration:String
    Field NAME:String
    Field FILE_RegistrationConfiguration:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RegistrationConfiguration()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.registrationCode_RegistrationConfiguration = "No Registration Code"
        Self.NAME = "registrationid"
        Self.FILE_RegistrationConfiguration = "Registration.dat"
    End Method
    

    Method jinit_RegistrationConfiguration:RegistrationConfiguration()
        Self.jfields_RegistrationConfiguration()
        Try
            If FileFactory_S.getInstance().isFile(Self.FILE_RegistrationConfiguration) Then
                Self.read()
            Else
                Self.write()
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.CONSTRUCTOR, e)
        End Try
        Return Self
    End Method
    

    Method read()
        Local fileInputStreamFactory:FileStreamFactory = FileStreamFactory_S.getInstance()
        Local fileInputStream:InputStream = fileInputStreamFactory.getFileInputStreamInstance(StringUtil_S.getInstance().EMPTY_STRING, Self.FILE_RegistrationConfiguration)
        Local dataInputStream_l:DataInputStream = New DataInputStream.jinit_DataInputStream(fileInputStream)
        Self.setRegistrationCode(dataInputStream_l.readUTF())
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append("Read Configuration: ").append(Self.toString()).toString(), Self, "read")
    End Method
    

    Method write()
        Local dataOutputStream:AbDataOutputStream = Null
        Try
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Write Configuration: ").append(Self.toString()).toString(), Self, "write")
            Local fileInputStreamFactory:FileStreamFactory = FileStreamFactory_S.getInstance()
            Local fileOutputStream:OutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil_S.getInstance().EMPTY_STRING, Self.FILE_RegistrationConfiguration)
            dataOutputStream = New AbDataOutputStream.jinit_AbDataOutputStream(fileOutputStream)
            dataOutputStream.writeUTF(Self.getRegistrationCode())
            dataOutputStream.flush()
        Finally
            StreamUtil_S.getInstance().close(dataOutputStream)
        End Try
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append("Registration Code: ").append(Self.getRegistrationCode()).toString()
    End Method
    

    Method setRegistrationCode(registrationCode:String)
        Self.registrationCode_RegistrationConfiguration = registrationCode
    End Method
    

    Method getRegistrationCode:String()
        Return Self.registrationCode_RegistrationConfiguration
    End Method
End Type

Type RegistrationConfiguration_S
    Global jinst:RegistrationConfiguration_S
    Field SINGLETON:RegistrationConfiguration

    Function jc:RegistrationConfiguration_S()
        If jinst = Null Then
            jinst = New RegistrationConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New RegistrationConfiguration.jinit_RegistrationConfiguration()
    End Method
    

    Function getInstance:RegistrationConfiguration()
        Return RegistrationConfiguration_S.jc().SINGLETON
    End Function
End Type

