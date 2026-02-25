//
//  HomeView.swift
//  ProfileManagment3
//
//  Created by Mac Mini on 26/02/2026.
//

import SwiftUI


struct HomeView: View {

    @ObservedObject var viewModel: HomeViewModel

    var body: some View {
        VStack(spacing: 24) {

            Text(Strings.Home.title)
                .font(FontTheme.title())
                .foregroundColor(ColorTheme.textPrimary)

            PrimaryButton(title: Strings.Home.buttonTitle) {
                viewModel.goToProfile()
            }
        }
        .padding()
        .background(ColorTheme.background)
        .ignoresSafeArea()
    }
}
