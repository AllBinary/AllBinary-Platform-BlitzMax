' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses TableMappingInterface AbFile Exception BasicArrayListD BasicArrayList StdUtil HashMap AbPathData PathUtil FileData JBoolean

Type FileTableMapping Extends JObject Implements TableMappingInterface
    Field file_FileTableMapping:AbFile
    

    Method jinit_FileTableMapping:FileTableMapping(file:AbFile)
        Self.file_FileTableMapping = file
        Return Self
    End Method
    

    Method getKey:Object()
        Return Self.file_FileTableMapping.getPath()
    End Method
    

    Method toVector:BasicArrayList()
        Local filePropertyVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        filePropertyVector.add(Self.file_FileTableMapping.getAbsolutePath())
        filePropertyVector.add(Self.file_FileTableMapping.getCanonicalPath())
        filePropertyVector.add(Self.file_FileTableMapping.getName())
        filePropertyVector.add(Self.file_FileTableMapping.getParent())
        filePropertyVector.add(Self.file_FileTableMapping.getPath())
        Return filePropertyVector
    End Method
    

    Method toHashMap:HashMap()
        Local filePropertyHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        Local pathData:AbPathData = AbPathData_S.getInstance()
        Local pathUtil_l:PathUtil = PathUtil_S.getInstance()
        Local rootFileName:String = pathData.getNameFromPath(pathUtil_l.getWithoutExtension(Self.file_FileTableMapping.getPath()))
        Local fileData_l:FileData = FileData_S.getInstance()
        filePropertyHashMap.put(fileData_l.ROOT_NAME, rootFileName)
        filePropertyHashMap.put(fileData_l.ISFILE, JBoolean_S.valueOf(Self.file_FileTableMapping.isFile()))
        filePropertyHashMap.put(fileData_l.ISDIRECTORY, JBoolean_S.valueOf(Self.file_FileTableMapping.isDirectory()))
        filePropertyHashMap.put(fileData_l.ISHIDDEN, JBoolean_S.valueOf(Self.file_FileTableMapping.isHidden()))
        filePropertyHashMap.put(fileData_l.ISABSOLUTE, JBoolean_S.valueOf(Self.file_FileTableMapping.isAbsolute()))
        filePropertyHashMap.put(fileData_l.ABSOLUTE_PATH, Self.file_FileTableMapping.getAbsolutePath())
        filePropertyHashMap.put(fileData_l.CANONICAL_PATH, Self.file_FileTableMapping.getCanonicalPath())
        filePropertyHashMap.put(fileData_l.NAME, Self.file_FileTableMapping.getName())
        filePropertyHashMap.put(fileData_l.PARENT, Self.file_FileTableMapping.getParent())
        filePropertyHashMap.put(fileData_l.PATH, Self.file_FileTableMapping.getPath())
        Return filePropertyHashMap
    End Method
End Type

Type FileTableMapping_S
    Global jinst:FileTableMapping_S

    Function jc:FileTableMapping_S()
        If jinst = Null Then
            jinst = New FileTableMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

