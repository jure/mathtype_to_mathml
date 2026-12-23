<?xml version="1.0" encoding="UTF-8"?>
<!--
// =====================================================
// Matrices
// =====================================================

// matrix translation (left, center, right)
matrix/l    = "<(ns)mtable columnalign='left'>$+$n#$-$n</(ns)mtable>";
matrix      = "<(ns)mtable>$+$n#$-$n</(ns)mtable>";
matrix/r    = "<(ns)mtable columnalign='right'>$+$n#$-$n</(ns)mtable>";

// matrix line translation (left, center, right)
matrow/l   = "<(ns)mtr columnalign='left'>$+$n#$-$n</(ns)mtr>$n";
matrow     = "<(ns)mtr>$+$n#$-$n</(ns)mtr>$n";
matrow/r   = "<(ns)mtr columnalign='right'>$+$n#$-$n</(ns)mtr>$n";

// matrix element translation (except for last element) (left, center, right)
matelem/l   = "<(ns)mtd columnalign='left'>$+$n#$-$n</(ns)mtd>$n";
matelem     = "<(ns)mtd>$+$n#$-$n</(ns)mtd>$n";
matelem/r   = "<(ns)mtd columnalign='right'>$+$n#$-$n</(ns)mtd>$n";

// matrix element translation (last element only) (left, center, right)
matelem/last/l   = "<(ns)mtd columnalign='left'>$+$n#$-$n</(ns)mtd>";
matelem/last     = "<(ns)mtd>$+$n#$-$n</(ns)mtd>";
matelem/last/r   = "<(ns)mtd columnalign='right'>$+$n#$-$n</(ns)mtd>";
 -->


<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="1.0">

    <!-- Matrices TODO -->
    <!-- Cells are stored row by row, so a new row starts every "cols" cells -->
    <xsl:template match="matrix[h_just='left']">
        <mtable columnalign="left">
            <xsl:variable name="cols" select="number(cols)"/>
            <xsl:apply-templates select="(slot | pile)[(position() - 1) mod $cols = 0]" mode="rows-left" />
        </mtable>
    </xsl:template>

    <xsl:template match="matrix[h_just='center']">
        <mtable>
            <xsl:variable name="cols" select="number(cols)"/>
            <xsl:apply-templates select="(slot | pile)[(position() - 1) mod $cols = 0]" mode="rows-center" />
        </mtable>
    </xsl:template>

    <xsl:template match="matrix[h_just='right']">
        <mtable columnalign="right">
            <xsl:variable name="cols" select="number(cols)"/>
            <xsl:apply-templates select="(slot | pile)[(position() - 1) mod $cols = 0]" mode="rows-right" />
        </mtable>
    </xsl:template>

    <xsl:template match="slot | pile" mode="rows-left">
        <xsl:variable name="cols" select="number(parent::*/cols)"/>
        <mtr columnalign="left">
            <xsl:apply-templates select="." mode="columns-left" />
            <xsl:apply-templates select="(following-sibling::slot | following-sibling::pile)[position() &lt; $cols]" mode="columns-left" />
        </mtr>
    </xsl:template>

    <xsl:template match="slot | pile" mode="rows-center">
        <xsl:variable name="cols" select="number(parent::*/cols)"/>
        <mtr columnalign="center">
            <xsl:apply-templates select="." mode="columns-center" />
            <xsl:apply-templates select="(following-sibling::slot | following-sibling::pile)[position() &lt; $cols]" mode="columns-center" />
        </mtr>
    </xsl:template>

    <xsl:template match="slot | pile" mode="rows-right">
        <xsl:variable name="cols" select="number(parent::*/cols)"/>
        <mtr columnalign="right">
            <xsl:apply-templates select="." mode="columns-right" />
            <xsl:apply-templates select="(following-sibling::slot | following-sibling::pile)[position() &lt; $cols]" mode="columns-right" />
        </mtr>
    </xsl:template>

    <xsl:template match="pile" mode="columns-left">
        <mtd columnalign="left">
            <xsl:apply-templates select="."/>
        </mtd>
    </xsl:template>

    <xsl:template match="pile" mode="columns-center">
        <mtd columnalign="center">
            <xsl:apply-templates select="."/>
        </mtd>
    </xsl:template>

    <xsl:template match="pile" mode="columns-right">
        <mtd columnalign="right">
            <xsl:apply-templates select="."/>
        </mtd>
    </xsl:template>

    <xsl:template match="slot" mode="columns-left">
        <mtd columnalign="left">
            <xsl:apply-templates />
        </mtd>
    </xsl:template>

    <xsl:template match="slot" mode="columns-center">
        <mtd columnalign="center">
            <xsl:apply-templates />
        </mtd>
    </xsl:template>

    <xsl:template match="slot" mode="columns-right">
        <mtd columnalign="right">
            <xsl:apply-templates />
        </mtd>
    </xsl:template>
</xsl:stylesheet>
