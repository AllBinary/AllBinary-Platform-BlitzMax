' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses LogUtil BasicArrayListD BasicArrayList LicenseInitInfoUtil PrintLicenseInitInfo PATH_GLOBALS File FileReader LineNumberReader Exception StringMaker LicenseInitInfo AbeClientInformationInterfaceFactory AbeClientInformationInterface XmlRpcAbeLicenseRetrievalClient AbeLicenseInterface CommonStrings

Type LicenseClientAndServerTest Extends JObject
    Field logUtil_t:LogUtil
    Field vector_LicenseClientAndServerTest:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LicenseClientAndServerTest()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.vector_LicenseClientAndServerTest = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_LicenseClientAndServerTest:LicenseClientAndServerTest(options:String[])
        Self.jfields_LicenseClientAndServerTest()
        LicenseInitInfoUtil_S.getInstance().setFilePath(PrintLicenseInitInfo_S.jc().PATH + PATH_GLOBALS_S.getInstance().INIT_PATH)
        If 1 Then
            Local index:Int = 1
            #jl1
            While index < options.Length
            Self.vector_LicenseClientAndServerTest.add(options[index])
                index :+ 1
            Wend
        End If
        If options.Length < 2 Then
            Local file_l:File = New File.jinit_File(PrintLicenseInitInfo_S.jc().PATH + "testlicenseservers.txt")
            Local reader:FileReader = New FileReader.jinit_FileReader(file_l)
            Local lineNumberReader_l:LineNumberReader = New LineNumberReader.jinit_LineNumberReader(reader)
            #jl2
            While lineNumberReader_l.ready()
                Self.vector_LicenseClientAndServerTest.add(lineNumberReader_l.readLine())
            Wend
        End If
        Return Self
    End Method
    

    Method test()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Try
            Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local TESTING:String = "Testing with new licence:<br/>"
            Local PROCESSING:String = "Processing: <br/>"
            Local END_:String = "<br/>End<br/>"
            Local RESULT:String = "Test Result: "
            Local size:Int = Self.vector_LicenseClientAndServerTest.size()
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < size
                stringBuffer.append(TESTING)
                Local serverName:String = String(Self.vector_LicenseClientAndServerTest.get(index))
                Try
                    Local licenseInitInfo_l:LicenseInitInfo = New LicenseInitInfo.jinit_LicenseInitInfo()
                    licenseInitInfo_l.addServer(serverName)
                    LicenseInitInfoUtil_S.getInstance().write(licenseInitInfo_l)
                    Local abeClientInformation:AbeClientInformationInterface = AbeClientInformationInterfaceFactory_S.getInstance()
                    Local xmlRpcAbeLicenseClient:XmlRpcAbeLicenseRetrievalClient = New XmlRpcAbeLicenseRetrievalClient.jinit_XmlRpcAbeLicenseRetrievalClient(abeClientInformation)
                    Local abeLicenseInterface_l:AbeLicenseInterface = AbeLicenseInterface(xmlRpcAbeLicenseClient.get(Null))
                    If abeLicenseInterface_l <> Null Then
                        stringBuffer.append(PROCESSING)
                        stringBuffer.append(abeLicenseInterface_l.toString())
                    End If
                    stringBuffer.append(END_)
                    Self.logUtil_t.putF(RESULT + stringBuffer.toString(), Self, "test")
                    stringBuffer.delete_(0, stringBuffer.length())
                Catch e:Exception
                    list.add(serverName)
                    Self.logUtil_t.put("Test Error: " + stringBuffer.toString(), Self, "test", e)
                End Try
                    index :+ 1
                Wend
            End If
            Self.logUtil_t.putF((("Total Servers Failed: " + String(list.size())) + " Failed Servers: ") + list.toString(), Self, "test")
        Catch e:Exception
            Self.logUtil_t.put("Test Error: " + stringBuffer.toString(), Self, "test", e)
        End Try
    End Method
End Type

Type LicenseClientAndServerTest_S
    Global jinst:LicenseClientAndServerTest_S

    Function jc:LicenseClientAndServerTest_S()
        If jinst = Null Then
            jinst = New LicenseClientAndServerTest_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function main(args:String[])
        Try
            Local licensingTest:LicenseClientAndServerTest = New LicenseClientAndServerTest.jinit_LicenseClientAndServerTest(args)
            licensingTest.test()
        Catch e:Exception
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            logUtil_l.put(CommonStrings_S.getInstance().EXCEPTION, "main()", "main()", e)
        End Try
    End Function
End Type

