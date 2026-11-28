#!/usr/bin/env bash

# A script to create solution filters to not build some projects (Experimental, Tests in Release config)
# at runtime by removing those specifically instead of maintaining actual files listing all other projects.

# start with a filter that copies the solution
# `new slnf`` can only create a blank, so we just feed it the solution's contents
dotnet new slnf --parent-solution Bnfour.WorkflowTesting.Proper.slnx --name Bnfour.WorkflowTesting.Proper.Release
# tail is used to skip the two-line header
dotnet sln Bnfour.WorkflowTesting.Proper.slnx list | tail -n +3\
    | xargs dotnet sln Bnfour.WorkflowTesting.Proper.Release.slnf add

# then remove the projects we don't have to build
# (in actual repos: remove Experimental first for a debug filter, copy it,
#   then remove Tests from a copy to create a release filter)
dotnet sln Bnfour.WorkflowTesting.Proper.Release.slnf remove Tests/Tests.csproj
