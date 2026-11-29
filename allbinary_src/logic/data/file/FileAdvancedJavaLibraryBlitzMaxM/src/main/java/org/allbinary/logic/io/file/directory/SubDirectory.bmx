' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.directory
' juses Directory BasicArrayList FileFilter AbFile StringMaker CommonSeps

Type SubDirectory Extends JObject
    Field directory_SubDirectory_t:Directory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SubDirectory()
        Self.directory_SubDirectory_t = Directory_S.getInstance()
    End Method
    

    Method jinit_SubDirectory:SubDirectory()
        Self.jfields_SubDirectory()
        Return Self
    End Method
    

    Method search:BasicArrayList(fileFilter_l:FileFilter, file:AbFile)
        Return Self.directory_SubDirectory_t.search(fileFilter_l, file, True)
    End Method
    

    Method search:BasicArrayList(file:AbFile)
        Return Self.directory_SubDirectory_t.search(file, True)
    End Method
    

    Method search:BasicArrayList(searchValue:String, file:AbFile)
        Return Self.directory_SubDirectory_t.search(searchValue, file, True)
    End Method
    

    Method search:BasicArrayList(level:Int, file:AbFile)
        Return Self.directory_SubDirectory_t.search(level, file, True)
    End Method
End Type

Type SubDirectory_S
    Global jinst:SubDirectory_S
    Field instance:SubDirectory

    Function jc:SubDirectory_S()
        If jinst = Null Then
            jinst = New SubDirectory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SubDirectory.jinit_SubDirectory()
    End Method
    

    Function getInstance:SubDirectory()
        Return SubDirectory_S.jc().instance
    End Function
    

    Function toString:String(files:BasicArrayList)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local NEW_LINE:String = CommonSeps_S.getInstance().NEW_LINE
        Local size:Int = files.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local file:AbFile = AbFile(files.get(index))
            stringBuffer.append(file.getPath())
            stringBuffer.append(NEW_LINE)
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Function
End Type

