' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses AbeLicenseInterface ABHashtable BasicArrayList LicenseType StdUtil AbeClientInformationData BasicArrayListD StringUtil LicenseTypeFactory StringValidationUtil StringMaker

Type AbeClientLicense Extends JObject Implements AbeLicenseInterface
    Field hashtable_AbeClientLicense:ABHashtable
    Field id_AbeClientLicense:String
    Field servers_AbeClientLicense:BasicArrayList
    Field special_AbeClientLicense:String
    Field licenseType_AbeClientLicense_t:LicenseType
    

    Method jinit_AbeClientLicense:AbeClientLicense(hashtable:ABHashtable)
        Self.hashtable_AbeClientLicense = StdUtil_S.getInstance().createHashtable()
        Local abeClientInformationData_l:AbeClientInformationData = AbeClientInformationData_S.getInstance()
        Local keyValue:Object = hashtable.get(abeClientInformationData_l.KEY)
        If keyValue <> Null Then
            If (String(keyValue) <> Null) Then
                Self.hashtable_AbeClientLicense.put(abeClientInformationData_l.KEY, keyValue)
            End If
        End If
        Self.id_AbeClientLicense = String(hashtable.get(abeClientInformationData_l.LICENSEID))
        Local vector:BasicArrayList = BasicArrayList(hashtable.get(abeClientInformationData_l.LICENSESERVERS))
        Self.servers_AbeClientLicense = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.servers_AbeClientLicense.add(vector.get(index))
                index :+ 1
            Wend
        End If
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Self.setSpecial(stringUtil_l.getNonNull(String(hashtable.get(abeClientInformationData_l.SPECIAL))))
        Local licenseTypeString:String = stringUtil_l.getNonNull(String(hashtable.get(abeClientInformationData_l.LICENSE_TYPE)))
        Self.licenseType_AbeClientLicense_t = LicenseTypeFactory_S.getInstance().getInstance(licenseTypeString)
        Return Self
    End Method
    

    Method hasKey:Int()
        Return Self.isValid()
    End Method
    

    Method getKey:String(keyName:String)
        Return String(Self.hashtable_AbeClientLicense.get(keyName))
    End Method
    

    Method getLicenseId:String()
        Return Self.id_AbeClientLicense
    End Method
    

    Method getServers:BasicArrayList()
        Return Self.servers_AbeClientLicense
    End Method
    

    Method isValid:Int()
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If (Not stringValidationUtil_l.isEmpty(Self.getKey(AbeClientInformationData_S.getInstance().KEY))) Then
            Return True
        End If
        Return False
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local BREAK:String = "<br/>"
        stringBuffer.append("License Id: ")
        stringBuffer.append(Self.getLicenseId())
        stringBuffer.append(BREAK)
        stringBuffer.append("Is Valid: ")
        stringBuffer.appendboolean(Self.isValid())
        stringBuffer.append(BREAK)
        stringBuffer.append("Keys: ")
        stringBuffer.append(Self.hashtable_AbeClientLicense.toString())
        stringBuffer.append(BREAK)
        Local serverVector:BasicArrayList = Self.getServers()
        Local size:Int = serverVector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local nextServerString:String = String(serverVector.get(index))
            stringBuffer.append("Server: ")
            stringBuffer.append(nextServerString)
            stringBuffer.append(BREAK)
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
    

    Method setSpecial(special:String)
        Self.special_AbeClientLicense = special
    End Method
    

    Method getSpecial:String()
        Return Self.special_AbeClientLicense
    End Method
    

    Method getLicenseType:LicenseType()
        Return Self.licenseType_AbeClientLicense_t
    End Method
End Type

Type AbeClientLicense_S
    Global jinst:AbeClientLicense_S

    Function jc:AbeClientLicense_S()
        If jinst = Null Then
            jinst = New AbeClientLicense_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function hasRequiredKeys:Int(resultHashtable:ABHashtable)
        Local abeClientInformationData_l:AbeClientInformationData = AbeClientInformationData_S.getInstance()
        If ((resultHashtable.containsKey(abeClientInformationData_l.LICENSEID) And resultHashtable.containsKey(abeClientInformationData_l.LICENSESERVERS)) And resultHashtable.containsKey(abeClientInformationData_l.KEY)) And resultHashtable.containsKey(abeClientInformationData_l.LICENSE_TYPE) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Function
End Type

