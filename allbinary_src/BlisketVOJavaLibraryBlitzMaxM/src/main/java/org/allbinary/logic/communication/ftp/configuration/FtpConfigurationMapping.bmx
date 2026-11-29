' Generated Code Do Not Modify
' package org.allbinary.logic.communication.ftp.configuration
' juses TableMappingInterface FtpConfigurationInterface StdUtil HashMap FtpConfigurationData Exception BasicArrayListD BasicArrayList

Type FtpConfigurationMapping Extends JObject Implements TableMappingInterface
    Field ftpConfigurationInterface_FtpConfigurationMapping_t:FtpConfigurationInterface
    

    Method jinit_FtpConfigurationMapping:FtpConfigurationMapping(ftpConfigurationInterface_l:FtpConfigurationInterface)
        Self.ftpConfigurationInterface_FtpConfigurationMapping_t = ftpConfigurationInterface_l
        Return Self
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(FtpConfigurationData_S.jc().SERVER, Self.ftpConfigurationInterface_FtpConfigurationMapping_t.getServer())
        hashMap_l.put(FtpConfigurationData_S.jc().USERNAME, Self.ftpConfigurationInterface_FtpConfigurationMapping_t.getUserName())
        hashMap_l.put(FtpConfigurationData_S.jc().PASSWORD, Self.ftpConfigurationInterface_FtpConfigurationMapping_t.getPassword())
        hashMap_l.put(FtpConfigurationData_S.jc().PATH, Self.ftpConfigurationInterface_FtpConfigurationMapping_t.getPath())
        Return hashMap_l
    End Method
    

    Method getKey:Object()
        Return FtpConfigurationData_S.jc().NAME
    End Method
    

    Method toVector:BasicArrayList()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        vector.add(Self.ftpConfigurationInterface_FtpConfigurationMapping_t.getServer())
        vector.add(Self.ftpConfigurationInterface_FtpConfigurationMapping_t.getUserName())
        vector.add(Self.ftpConfigurationInterface_FtpConfigurationMapping_t.getPassword())
        vector.add(Self.ftpConfigurationInterface_FtpConfigurationMapping_t.getPath())
        Return vector
    End Method
End Type

Type FtpConfigurationMapping_S
    Global jinst:FtpConfigurationMapping_S

    Function jc:FtpConfigurationMapping_S()
        If jinst = Null Then
            jinst = New FtpConfigurationMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

